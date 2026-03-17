import 'package:flutter/material.dart';
import '../models/dog.dart';
import '../services/dog_service.dart';

class DogList extends StatefulWidget {
  const DogList({super.key});

  @override
  State<DogList> createState() => _DogListState();
}

class _DogListState extends State<DogList> {
  final DogService _dogService = DogService();
  final TextEditingController _controller = TextEditingController();
  
  List<Dog> _dogs = [];
  bool _isLoading = false;
  String _errorMessage = '';

  Future<void> _loadDogs() async {
    final query = _controller.text.trim();
    if (query.isEmpty) return;

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _dogs = [];
    });

    try {
      final dogs = await _dogService.fetchDogs(query);
      setState(() {
        _dogs = dogs;
        if (_dogs.isEmpty) {
          _errorMessage = 'Порода не найдена. Попробуйте ввести на английском (например, husky)';
        }
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Введите породу (напр. retriever)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.pets),
                  ),
                  onSubmitted: (_) => _loadDogs(),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _loadDogs,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
                ),
                child: const Icon(Icons.search),
              ),
            ],
          ),
        ),
        
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _errorMessage.isNotEmpty
                  ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)))
                  : _dogs.isEmpty
                      ? const Center(child: Text('Найдите свою любимую породу 🐕', style: TextStyle(fontSize: 16)))
                      : ListView.builder(
                          itemCount: _dogs.length,
                          itemBuilder: (context, index) {
                            final dog = _dogs[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              clipBehavior: Clip.antiAlias,
                              elevation: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (dog.imageLink.isNotEmpty)
                                    Image.network(
                                      dog.imageLink,
                                      height: 200,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => 
                                        const SizedBox(height: 200, child: Center(child: Icon(Icons.broken_image, size: 50))),
                                    ),
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          dog.name,
                                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 8),
                                        Text('Группа породы: ${dog.breedGroup}'),
                                        Text('Продолжительность жизни: ${dog.lifeExpectancy}'),
                                        Text('Уровень энергии (1-5): ${dog.energy}'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
        ),
      ],
    );
  }
}