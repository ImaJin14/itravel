import 'package:flutter/material.dart';
import '../../gemini_service.dart';

class iChat extends StatefulWidget {
  static const String id = "iChat";
  const iChat({Key? key}) : super(key: key);

  @override
  State<iChat> createState() => _iChatState();
}

class _iChatState extends State<iChat> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _textController = TextEditingController();
  final GeminiService _geminiService = GeminiService();
  bool _isLoading = false;

  void _handleSubmitted(String text) async {
    _textController.clear();
    ChatMessage userMessage = ChatMessage(
      text: text,
      isUser: true,
    );
    setState(() {
      _messages.insert(0, userMessage);
      _isLoading = true;
    });

    try {
      String response = await _geminiService.generateResponse(text);
      if (!mounted) return;
      ChatMessage aiMessage = ChatMessage(
        text: response,
        isUser: false,
      );
      setState(() {
        _messages.insert(0, aiMessage);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      ChatMessage errorMessage = ChatMessage(
        text: "Sorry, I couldn't process that. Error: $e",
        isUser: false,
      );
      setState(() {
        _messages.insert(0, errorMessage);
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('iChat'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Center(
              child: Text(
                'Welcome to iChat!',
                style: TextStyle(fontSize: 24, color: Colors.blueGrey),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              reverse: true,
              itemBuilder: (_, int index) {
                return _messages[index];
              },
              itemCount: _messages.length,
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          const Divider(height: 1.0),
          Container(
            decoration: BoxDecoration(color: Theme.of(context).cardColor),
            child: _buildTextComposer(),
          ),
          ElevatedButton(
            onPressed: () {
              _handleSubmitted("Test message");
            },
            child: Text("Add Test Message"),
          ),
        ],
      ),
    );
  }

  Widget _buildTextComposer() {
    return IconTheme(
      data: IconThemeData(color: Theme.of(context).colorScheme.secondary),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          children: [
            Flexible(
              child: TextField(
                controller: _textController,
                onSubmitted: (text) {
                  _handleSubmitted(text);
                },
                decoration: const InputDecoration.collapsed(hintText: 'Send a message'),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              child: IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  _handleSubmitted(_textController.text);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatMessage extends StatelessWidget {
  const ChatMessage({required this.text, required this.isUser, Key? key}) : super(key: key);

  final String text;
  final bool isUser;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(child: Text(isUser ? 'You' : 'iChat')),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(isUser ? 'You' : 'iChat', style: Theme.of(context).textTheme.titleMedium),
                Container(
                  margin: const EdgeInsets.only(top: 5.0),
                  child: Text(text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}