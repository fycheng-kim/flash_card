import 'package:logger/logger.dart';

class LoggerService {
  static final LoggerService _instance = LoggerService._internal();
  factory LoggerService() => _instance;

  late final Logger logger;

  LoggerService._internal();

  Future<void> init() async {
    logger = Logger(
      printer: PrettyPrinter(
        methodCount: 1,
        errorMethodCount: 5,
        lineLength: 80,
        colors: false,
        printEmojis: false,
        printTime: true,
      ),
      output: ConsoleOutput(),
    );

    logger.i("Logger initialized.");
  }
}
