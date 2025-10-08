// TODO: Import UUID package for generating unique IDs
// TODO: Import 'package:uuid/uuid.dart'

/// TODO: Create enum MessageRole
/// Defines who sent the message in the AI chat
/// This follows OpenAI's chat API message role structure
///
/// Define three roles:
///   - user (messages from the app user)
///   - assistant (messages from the AI)
///   - system (system instructions/context for AI)
///
/// Example:
/// enum MessageRole {
///   user,
///   assistant,
///   system
/// }

/// AiMessageModel represents a single message in the AI chat conversation
/// This is a data model for storing chat history
/// Each message has a role (user/assistant/system) and content (the text)
class AiMessageModel {
  // ============================================
  // TODO: DEFINE FIELDS - Message properties
  // ============================================

  /// TODO: Define unique identifier for this message
  /// Type: String
  /// Hint: final String id;

  /// TODO: Define the role of the message sender
  /// Type: MessageRole (the enum you created above)
  /// Example: MessageRole.user or MessageRole.assistant
  /// Hint: final MessageRole role;

  /// TODO: Define the message text content
  /// Type: String
  /// Example: "How many calories did I burn today?"
  /// Hint: final String content;

  /// TODO: Define when the message was sent/created
  /// Type: DateTime
  /// Hint: final DateTime timestamp;

  /// TODO: OPTIONAL - Define whether message is still loading
  /// Type: bool
  /// Default: false
  /// Useful for showing typing indicator while AI responds
  /// Hint: final bool isLoading;

  // ============================================
  // TODO: DEFAULT CONSTRUCTOR
  // ============================================

  /// TODO: Create constructor AiMessageModel({...})
  /// All fields required except isLoading (default: false)
  ///
  /// Example:
  /// AiMessageModel({
  ///   required this.id,
  ///   required this.role,
  ///   required this.content,
  ///   required this.timestamp,
  ///   this.isLoading = false,
  /// });

  // ============================================
  // TODO: FACTORY CONSTRUCTOR - Create new message
  // ============================================

  /// TODO: Create factory constructor AiMessageModel.create({...})
  /// Automatically generates ID and timestamp
  ///
  /// Parameters:
  ///   - required MessageRole role
  ///   - required String content
  ///   - bool isLoading = false
  ///
  /// Implementation:
  /// 1. Generate UUID for id
  /// 2. Set timestamp to current time
  /// 3. Return new AiMessageModel
  ///
  /// Example:
  /// factory AiMessageModel.create({
  ///   required MessageRole role,
  ///   required String content,
  ///   bool isLoading = false,
  /// }) {
  ///   return AiMessageModel(
  ///     id: const Uuid().v4(),
  ///     role: role,
  ///     content: content,
  ///     timestamp: DateTime.now(),
  ///     isLoading: isLoading,
  ///   );
  /// }

  // ============================================
  // TODO: FACTORY CONSTRUCTOR - From JSON
  // ============================================

  /// TODO: Create factory constructor AiMessageModel.fromJson(Map<String, dynamic> json)
  ///
  /// Expected JSON structure:
  /// {
  ///   "id": "msg123",
  ///   "role": "user",
  ///   "content": "How many calories did I burn?",
  ///   "timestamp": "2024-01-15T14:30:00Z",
  ///   "is_loading": false
  /// }
  ///
  /// Implementation:
  /// 1. Extract fields from json
  /// 2. For role enum:
  ///    MessageRole.values.firstWhere(
  ///      (e) => e.name == json['role'],
  ///      orElse: () => MessageRole.user
  ///    )
  /// 3. Parse timestamp: DateTime.parse(json['timestamp'] as String)
  /// 4. Handle optional isLoading: json['is_loading'] as bool? ?? false
  ///
  /// Return new AiMessageModel with all fields

  // ============================================
  // TODO: TO JSON METHOD
  // ============================================

  /// TODO: Create method Map<String, dynamic> toJson()
  ///
  /// Convert to JSON for storage:
  /// {
  ///   'id': id,
  ///   'role': role.name,
  ///   'content': content,
  ///   'timestamp': timestamp.toIso8601String(),
  ///   'is_loading': isLoading,
  /// }

  // ============================================
  // TODO: COPY WITH METHOD
  // ============================================

  /// TODO: Create method AiMessageModel copyWith({...})
  /// Useful for updating message state (like changing isLoading)
  ///
  /// Example:
  /// AiMessageModel copyWith({
  ///   String? id,
  ///   MessageRole? role,
  ///   String? content,
  ///   DateTime? timestamp,
  ///   bool? isLoading,
  /// }) {
  ///   return AiMessageModel(
  ///     id: id ?? this.id,
  ///     role: role ?? this.role,
  ///     content: content ?? this.content,
  ///     timestamp: timestamp ?? this.timestamp,
  ///     isLoading: isLoading ?? this.isLoading,
  ///   );
  /// }

  // ============================================
  // TODO: GETTER METHODS - Helper properties
  // ============================================

  /// TODO: Create getter bool get isUser
  /// Returns true if message is from user
  /// Example: bool get isUser => role == MessageRole.user;

  /// TODO: Create getter bool get isAssistant
  /// Returns true if message is from AI assistant
  /// Example: bool get isAssistant => role == MessageRole.assistant;

  /// TODO: Create getter bool get isSystem
  /// Returns true if message is system message
  /// Example: bool get isSystem => role == MessageRole.system;

  /// TODO: OPTIONAL - Create getter for formatted timestamp
  /// Example:
  /// String get formattedTime {
  ///   final hour = timestamp.hour;
  ///   final minute = timestamp.minute.toString().padLeft(2, '0');
  ///   final period = hour >= 12 ? 'PM' : 'AM';
  ///   final hour12 = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
  ///   return '$hour12:$minute $period';
  /// }
  /// This would return "2:30 PM" for display in chat bubbles
}
