import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/error/exceptions.dart';
import '../models/sample_model.dart';

/// Sample Local Data Source Interface
///
/// Abstract class defining the contract for local data storage operations.
/// This handles caching sample data locally for offline access and performance.
abstract class SampleLocalDataSource {
  /// Cache samples list locally
  Future<void> cacheSamples(List<SampleModel> samples);

  /// Get cached samples list
  Future<List<SampleModel>> getCachedSamples();

  /// Cache a single sample
  Future<void> cacheSample(SampleModel sample);

  /// Get a cached sample by ID
  Future<SampleModel> getCachedSample(String sampleId);

  /// Remove sample from cache
  Future<void> removeCachedSample(String sampleId);

  /// Clear all cached samples
  Future<void> clearSamplesCache();

  /// Check if samples are cached
  Future<bool> isValidCache();
}

/// Sample Local Data Source Implementation
///
/// Concrete implementation using SharedPreferences for local storage.
/// Provides caching functionality for samples to enable:
/// - Offline access to previously loaded data
/// - Improved performance by reducing API calls
/// - Better user experience with instant data loading
///
/// Uses JSON serialization to store SampleModel objects as strings.
class SampleLocalDataSourceImpl implements SampleLocalDataSource {
  /// SharedPreferences instance for local storage
  ///
  /// SharedPreferences provides persistent key-value storage that survives
  /// app restarts. It's injected via constructor from GetIt service locator
  /// which is configured in injection.dart.
  final SharedPreferences sharedPreferences;

  /// Cache keys for different data types
  static const String _samplesListKey = 'CACHED_SAMPLES_LIST';
  static const String _samplePrefix = 'CACHED_SAMPLE_';
  static const String _cacheTimestampKey = 'SAMPLES_CACHE_TIMESTAMP';

  /// Cache validity duration (1 hour)
  static const Duration _cacheValidityDuration = Duration(hours: 1);

  /// Constructor injection
  ///
  /// SharedPreferences instance is provided by GetIt service locator.
  /// This enables:
  /// - Easy testing with mock SharedPreferences
  /// - Consistent configuration across the app
  /// - Proper lifecycle management
  SampleLocalDataSourceImpl({required this.sharedPreferences});

  /// Cache list of samples locally
  ///
  /// Stores the samples list as JSON string in SharedPreferences.
  /// Also stores timestamp for cache validity checking.
  ///
  /// Used by repository when API call succeeds to cache fresh data.
  @override
  Future<void> cacheSamples(List<SampleModel> samples) async {
    try {
      // Convert samples to JSON list
      final List<Map<String, dynamic>> jsonList = samples
          .map((sample) => sample.toJson())
          .toList();

      // Store as JSON string
      final String jsonString = json.encode(jsonList);
      await sharedPreferences.setString(_samplesListKey, jsonString);

      // Store cache timestamp for validity checking
      final int timestamp = DateTime.now().millisecondsSinceEpoch;
      await sharedPreferences.setInt(_cacheTimestampKey, timestamp);

      // Also cache individual samples for quick access
      for (final sample in samples) {
        await cacheSample(sample);
      }
    } catch (e) {
      throw CacheException('Failed to cache samples: $e');
    }
  }

  /// Retrieve cached samples list
  ///
  /// Loads samples from SharedPreferences and converts back to SampleModel objects.
  /// Throws CacheException if no cache exists or cache is invalid.
  ///
  /// Used by repository when network is unavailable or as fallback.
  @override
  Future<List<SampleModel>> getCachedSamples() async {
    try {
      // Check if cache is valid
      if (!await isValidCache()) {
        throw CacheException('Cache is expired or invalid');
      }

      // Get JSON string from SharedPreferences
      final String? jsonString = sharedPreferences.getString(_samplesListKey);

      if (jsonString == null) {
        throw CacheException('No cached samples found');
      }

      // Parse JSON string to List<SampleModel>
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((json) => SampleModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (e is CacheException) {
        rethrow;
      }
      throw CacheException('Failed to retrieve cached samples: $e');
    }
  }

  /// Cache a single sample
  ///
  /// Stores individual sample for quick access by ID.
  /// Used when fetching sample details or after creating/updating a sample.
  @override
  Future<void> cacheSample(SampleModel sample) async {
    try {
      final String key = _samplePrefix + sample.id;
      final String jsonString = json.encode(sample.toJson());
      await sharedPreferences.setString(key, jsonString);
    } catch (e) {
      throw CacheException('Failed to cache sample: $e');
    }
  }

  /// Get cached sample by ID
  ///
  /// Retrieves specific sample from cache without loading entire list.
  /// Useful for quick access to recently viewed sample details.
  @override
  Future<SampleModel> getCachedSample(String sampleId) async {
    try {
      final String key = _samplePrefix + sampleId;
      final String? jsonString = sharedPreferences.getString(key);

      if (jsonString == null) {
        throw CacheException('Sample not found in cache');
      }

      final Map<String, dynamic> json =
          jsonDecode(jsonString) as Map<String, dynamic>;
      return SampleModel.fromJson(json);
    } catch (e) {
      if (e is CacheException) {
        rethrow;
      }
      throw CacheException('Failed to retrieve cached sample: $e');
    }
  }

  /// Remove sample from cache
  ///
  /// Removes specific sample from local storage.
  /// Used after successful deletion to keep cache in sync.
  @override
  Future<void> removeCachedSample(String sampleId) async {
    try {
      final String key = _samplePrefix + sampleId;
      await sharedPreferences.remove(key);

      // Also update the samples list cache if it exists
      try {
        final List<SampleModel> cachedSamples = await getCachedSamples();
        final List<SampleModel> updatedSamples = cachedSamples
            .where((sample) => sample.id != sampleId)
            .toList();
        await cacheSamples(updatedSamples);
      } catch (e) {
        // Ignore if samples list cache doesn't exist
      }
    } catch (e) {
      throw CacheException('Failed to remove cached sample: $e');
    }
  }

  /// Clear all cached samples
  ///
  /// Removes all sample-related data from local storage.
  /// Used when user logs out or when cache needs to be refreshed.
  @override
  Future<void> clearSamplesCache() async {
    try {
      // Remove samples list cache
      await sharedPreferences.remove(_samplesListKey);
      await sharedPreferences.remove(_cacheTimestampKey);

      // Remove all individual sample caches
      final Set<String> keys = sharedPreferences.getKeys();
      for (final String key in keys) {
        if (key.startsWith(_samplePrefix)) {
          await sharedPreferences.remove(key);
        }
      }
    } catch (e) {
      throw CacheException('Failed to clear samples cache: $e');
    }
  }

  /// Check if cached data is still valid
  ///
  /// Verifies that cache exists and hasn't expired.
  /// Used to determine whether to use cached data or fetch fresh data.
  @override
  Future<bool> isValidCache() async {
    try {
      // Check if samples list exists
      final String? jsonString = sharedPreferences.getString(_samplesListKey);
      if (jsonString == null) {
        return false;
      }

      // Check cache timestamp
      final int? timestamp = sharedPreferences.getInt(_cacheTimestampKey);
      if (timestamp == null) {
        return false;
      }

      // Check if cache is within validity period
      final DateTime cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final DateTime now = DateTime.now();
      final Duration difference = now.difference(cacheTime);

      return difference <= _cacheValidityDuration;
    } catch (e) {
      // If any error occurs, consider cache invalid
      return false;
    }
  }
}
