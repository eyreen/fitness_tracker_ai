// TODO: Import necessary packages
// TODO: Import 'dart:convert' for JSON encoding
// TODO: Import 'dart:io' for File operations
// TODO: Import 'package:http/http.dart' as http for API requests
// TODO: Import 'package:image_picker/image_picker.dart' for camera/gallery access
// TODO: Import '../../core/constants/app_constants.dart' for configuration

/// OcrService handles scanning and text extraction from images
/// Used for scanning nutrition labels on food packaging
/// This service uses OpenAI Vision API to extract text from images
class OcrService {
  // ============================================
  // TODO: SINGLETON PATTERN
  // ============================================

  /// TODO: Implement singleton pattern
  /// - Private static instance variable
  /// - Public getter for instance
  /// - Private constructor

  // ============================================
  // TODO: IMAGE PICKER INSTANCE
  // ============================================

  /// TODO: Create ImagePicker instance for camera/gallery access
  /// Hint: final ImagePicker _picker = ImagePicker();

  // ============================================
  // TODO: PICK IMAGE FROM CAMERA
  // ============================================

  /// TODO: Create method to take photo with camera
  /// Future<File?> pickImageFromCamera() async
  ///
  /// Implementation:
  /// 1. Use image picker to open camera:
  ///    final XFile? image = await _picker.pickImage(
  ///      source: ImageSource.camera,
  ///      imageQuality: AppConstants.imageQuality,
  ///    );
  ///
  /// 2. If image is null (user cancelled), return null
  ///
  /// 3. Convert XFile to File:
  ///    return File(image.path);
  ///
  /// 4. Wrap in try-catch

  // ============================================
  // TODO: PICK IMAGE FROM GALLERY
  // ============================================

  /// TODO: Create method to select from gallery
  /// Future<File?> pickImageFromGallery() async
  ///
  /// Same as above but use ImageSource.gallery

  // ============================================
  // TODO: SCAN NUTRITION LABEL
  // Extract text from nutrition label image
  // ============================================

  /// TODO: Create method to scan nutrition label
  /// Future<Map<String, dynamic>> scanNutritionLabel(File imageFile) async
  ///
  /// This uses AI to read nutrition labels and extract information
  ///
  /// Implementation:
  /// 1. Convert image to base64:
  ///    final bytes = await imageFile.readAsBytes();
  ///    final base64Image = base64Encode(bytes);
  ///
  /// 2. Create prompt for AI:
  ///    final prompt = '''
  ///    Extract nutrition information from this food label.
  ///    Return JSON with:
  ///    - product_name: name of the product
  ///    - serving_size: serving size (e.g., "1 cup", "100g")
  ///    - calories: calories per serving (number)
  ///    - protein: protein in grams (number)
  ///    - carbs: total carbohydrates in grams (number)
  ///    - fats: total fat in grams (number)
  ///    - fiber: dietary fiber in grams (number, optional)
  ///    - sugar: sugar in grams (number, optional)
  ///    - sodium: sodium in mg (number, optional)
  ///
  ///    If you cannot read the label clearly, set confidence to "low".
  ///    Return only valid JSON.
  ///    ''';
  ///
  /// 3. Send to OpenAI Vision API (similar to AiService.analyzeFoodImage)
  ///
  /// 4. Parse and return the JSON response

  // ============================================
  // TODO: COMPRESS IMAGE
  // Reduce image size before upload/analysis
  // ============================================

  /// TODO: Create method to compress image
  /// Future<File> compressImage(File imageFile) async
  ///
  /// This is optional but recommended to save bandwidth
  ///
  /// You can use the image package to resize:
  /// 1. Read image bytes
  /// 2. Decode image
  /// 3. Resize to max width/height from AppConstants
  /// 4. Encode with specified quality
  /// 5. Save to new file
  /// 6. Return compressed file
  ///
  /// Or use a package like flutter_image_compress

  // ============================================
  // TODO: CONVERT TO BASE64
  // Helper method to convert image to base64
  // ============================================

  /// TODO: Create helper method
  /// Future<String> imageToBase64(File imageFile) async
  ///
  /// Implementation:
  /// final bytes = await imageFile.readAsBytes();
  /// return base64Encode(bytes);
}
