// TODO: Import Flutter Material package
// TODO: Import '../../../data/models/ai_message_model.dart'

/// ChatBubble displays a single message in the chat
/// Different styling for user vs assistant messages
/// Same as SmartBooks AI's ChatBubble
class ChatBubble extends StatelessWidget {
  // TODO: Define properties
  // - final AiMessageModel message

  // TODO: Create constructor

  // TODO: Implement build method
  // Return Container/Row with:
  // - Align to right if user message, left if assistant
  // - Different background colors (user: primary color, assistant: grey)
  // - Different text colors (user: white, assistant: dark)
  // - Rounded corners (more rounded on one side based on sender)
  // - Message content text
  // - Timestamp text (small, muted)
  //
  // Example layout:
  // Row(
  //   mainAxisAlignment: message.isUser
  //     ? MainAxisAlignment.end
  //     : MainAxisAlignment.start,
  //   children: [
  //     Container(
  //       constraints: BoxConstraints(maxWidth: screenWidth * 0.75),
  //       padding: EdgeInsets.all(12),
  //       decoration: BoxDecoration(
  //         color: message.isUser ? primaryColor : Colors.grey[200],
  //         borderRadius: BorderRadius.circular(16),
  //       ),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text(message.content),
  //           SizedBox(height: 4),
  //           Text(formattedTime, style: small muted),
  //         ],
  //       ),
  //     ),
  //   ],
  // )
}
