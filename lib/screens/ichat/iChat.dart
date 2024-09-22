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

  @override
  void initState() {
    super.initState();
    _initializeGeminiService();
  }

  Future<void> _initializeGeminiService() async {
    try {
      await _geminiService.loadApiKey();
      print("GeminiService initialized with API key: ${_geminiService.apiKey}");
    } catch (e) {
      print("Error initializing GeminiService: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error initializing GeminiService: $e')),
      );
    }
  }

  void _handleSubmitted(String text) async {
    print("_handleSubmitted called with text: $text");
    _textController.clear();
    ChatMessage userMessage = ChatMessage(
      text: text,
      isUser: true,
    );
    setState(() {
      _messages.insert(0, userMessage);
      _isLoading = true;
      print("setState called, messages count: ${_messages.length}");
    });

    try {
      String response = await _geminiService.generateResponse(text);
      print("Received response: $response");
      ChatMessage aiMessage = ChatMessage(
        text: response,
        isUser: false,
      );
      setState(() {
        _messages.insert(0, aiMessage);
        _isLoading = false;
        print("setState called again, messages count: ${_messages.length}");
      });
    } catch (e) {
      print('Error in _handleSubmitted: $e');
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
    print("Building iChat. Messages count: ${_messages.length}");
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
                print("Building ListView item at index $index");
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
              print("Test button pressed");
              _handleSubmitted("Test message");
            },
            child: Text("Add Test Message"),
          ),
        ],
      ),
    );
  }

  Widget _buildTextComposer() {
    print("Building text composer");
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
                  print("TextField submitted: $text");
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
                  print("Send button pressed");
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