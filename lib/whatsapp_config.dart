class WhatsAppConfig {
  // ========================================
  // WHATSAPP BUSINESS API CREDENTIALS
  // ========================================
  static const String phoneNumberId = '857815490746141';
  static const String accessToken =
      'EAAPteAlTBC8BPg48mVgbNQZAf6grXLtVqdRZCjN6iGd6ywPNap7wZCt3XVYfeIxVl9LlX18t6k2az2OWWzCDmTa4RjCuBjeofrkJNUQXMrFMolmDKbpf1ZBX5pOhRD6NoZCe3ypreJ87FBDo9CgsRsbRwj52WEZCedZCIB9zjOCd6LZCe1pgO3xJB4f1sUJQpgZDZD';
  static const String businessAccountId = '687301850591309';

  // ========================================
  // API CONFIGURATION
  // ========================================
  static const String apiVersion = 'v22.0';
  static const String baseUrl = 'https://graph.facebook.com';
  static const String defaultCountryCode = '91'; // India

  // ========================================
  // WEBHOOK CONFIGURATION
  // ========================================
  static const String webhookUrl =
      'https://whatsapp-webhook-4fhv.onrender.com/webhook';
  static const String webhookVerifyToken = 'my_webhook_token_123';

  // ========================================
  // BUSINESS INFORMATION
  // ========================================
  static const String businessName = 'Your Business Name';
  static const String businessEmail = 'support@yourbusiness.com';
  static const String businessPhone = '+91-9999999999';
  static const String businessWebsite = 'https://yourbusiness.com';
  static const String businessAddress = 'Your Business Address, City, State';

  // Business Hours
  static const String businessHours = '9:00 AM - 6:00 PM (Mon-Fri)';
  static const String businessTimezone = 'IST (UTC+5:30)';

  // ========================================
  // APPROVED TEMPLATES
  // ========================================
  static const Map<String, Map<String, dynamic>> templates = {
    'hello_world': {
      'name': 'hello_world',
      'language': 'en_US',
      'category': 'UTILITY',
      'preview': 'Hello World',
      'description': 'Simple greeting template',
      'status': 'APPROVED',
    },
    'welcome_message': {
      'name': 'welcome_message',
      'language': 'en_US',
      'category': 'MARKETING',
      'preview': 'Welcome to our service!',
      'description': 'Welcome new customers',
      'status': 'PENDING', // Change to APPROVED when ready
    },
    'order_confirmation': {
      'name': 'order_confirmation',
      'language': 'en_US',
      'category': 'UTILITY',
      'preview': 'Your order has been confirmed',
      'description': 'Order confirmation message',
      'status': 'PENDING',
    },
  };

  // ========================================
  // PRICING PLANS
  // ========================================
  static const Map<String, Map<String, dynamic>> pricingPlans = {
    'basic': {
      'name': 'Basic Plan',
      'price': '₹999',
      'duration': 'per month',
      'features': [
        '1000 messages/month',
        'Basic auto-replies',
        'Email support',
        'Template messages',
      ],
      'popular': false,
    },
    'premium': {
      'name': 'Premium Plan',
      'price': '₹1999',
      'duration': 'per month',
      'features': [
        '5000 messages/month',
        'Advanced auto-replies',
        'Priority support',
        'Custom templates',
        'Analytics dashboard',
        'Multi-agent support',
      ],
      'popular': true,
    },
    'enterprise': {
      'name': 'Enterprise Plan',
      'price': 'Custom',
      'duration': 'contact us',
      'features': [
        'Unlimited messages',
        'Custom integrations',
        'Dedicated support',
        'Advanced analytics',
        'API access',
        'White-label solution',
        'SLA guarantee',
      ],
      'popular': false,
    },
  };

  // ========================================
  // AUTO-REPLY RESPONSES
  // ========================================
  static const Map<String, String> autoReplies = {
    'greeting':
        '👋 Hello! Welcome to $businessName. How can I help you today?\n\nType "help" to see available options.',
    'help_menu': '🤖 I can help you with:\n\n'
        '📦 Order status - type "order"\n'
        '💰 Pricing info - type "price"\n'
        '📞 Contact support - type "contact"\n'
        'ℹ️ About us - type "info"\n'
        '🕒 Business hours - type "hours"\n\n'
        'Just type any keyword!',
    'order_status': '📦 Order Status Check\n\n'
        'To check your order status, please provide:\n'
        '• Your order ID (e.g., ORD12345)\n'
        '• Phone number used for order\n\n'
        'Our team will respond within 2 hours during business hours.',
    'pricing_info': '💰 Our Pricing Plans:\n\n'
        '🔹 Basic Plan: ₹999/month\n'
        '   • 1000 messages\n'
        '   • Basic features\n\n'
        '🔸 Premium Plan: ₹1999/month ⭐ POPULAR\n'
        '   • 5000 messages\n'
        '   • Advanced features\n\n'
        '🔹 Enterprise: Custom pricing\n'
        '   • Unlimited messages\n'
        '   • Custom solutions\n\n'
        'Contact us for detailed information!',
    'contact_info': '📞 Contact Information:\n\n'
        '🏢 $businessName\n'
        '📧 Email: $businessEmail\n'
        '📱 Phone: $businessPhone\n'
        '🌐 Website: $businessWebsite\n'
        '📍 Address: $businessAddress\n\n'
        '🕒 Business Hours: $businessHours\n'
        '⏰ Timezone: $businessTimezone\n\n'
        'We\'ll respond within 2 hours!',
    'business_info': 'ℹ️ About $businessName\n\n'
        'We provide premium WhatsApp automation solutions for businesses of all sizes.\n\n'
        '✅ Automated customer support\n'
        '✅ Order management system\n'
        '✅ Marketing campaigns\n'
        '✅ Multi-language support\n'
        '✅ Analytics & reporting\n'
        '✅ 24/7 reliability\n\n'
        'Trusted by 1000+ businesses worldwide!\n\n'
        'Type "contact" to get in touch!',
    'business_hours': '🕒 Business Hours\n\n'
        '📅 Monday - Friday: 9:00 AM - 6:00 PM\n'
        '📅 Saturday: 10:00 AM - 4:00 PM\n'
        '📅 Sunday: Closed\n\n'
        '⏰ Timezone: $businessTimezone\n\n'
        '🤖 This automated assistant is available 24/7\n'
        '👨‍💼 Human support during business hours\n\n'
        'For urgent matters, please email us at $businessEmail',
    'thanks_response': '😊 You\'re welcome! We\'re always happy to help.\n\n'
        'Is there anything else I can assist you with?\n\n'
        'Type "help" to see all available options.',
    'goodbye_response': '👋 Goodbye! Thanks for contacting $businessName.\n\n'
        'Feel free to message us anytime. We\'re here to help!\n\n'
        'Have a wonderful day! 😊',
    'default_response': '🤖 Thanks for your message! I\'m an automated assistant.\n\n'
        'I didn\'t quite understand your request, but our team has been notified and will get back to you soon.\n\n'
        'Type "help" to see what I can assist with right now, or contact us directly:\n'
        '📧 $businessEmail\n'
        '📱 $businessPhone',
  };

  // ========================================
  // QUICK REPLY BUTTONS
  // ========================================
  static const List<Map<String, String>> quickReplies = [
    {'id': 'help', 'title': '❓ Help'},
    {'id': 'order', 'title': '📦 Order Status'},
    {'id': 'price', 'title': '💰 Pricing'},
    {'id': 'contact', 'title': '📞 Contact'},
  ];

  // ========================================
  // MESSAGE CATEGORIES
  // ========================================
  static const Map<String, List<String>> messageCategories = {
    'greetings': [
      'hello',
      'hi',
      'hey',
      'good morning',
      'good afternoon',
      'good evening'
    ],
    'help': ['help', 'menu', 'options', 'what can you do', 'assist'],
    'orders': ['order', 'status', 'tracking', 'delivery', 'shipment'],
    'pricing': ['price', 'cost', 'rate', 'pricing', 'plan', 'subscription'],
    'contact': ['contact', 'support', 'call', 'email', 'reach'],
    'business': ['info', 'about', 'company', 'business', 'service'],
    'hours': ['hours', 'time', 'open', 'closed', 'schedule'],
    'thanks': ['thank', 'thanks', 'appreciate', 'grateful'],
    'goodbye': ['bye', 'goodbye', 'see you', 'farewell', 'exit'],
  };

  // ========================================
  // API ENDPOINTS
  // ========================================
  static String get messagesEndpoint =>
      '$baseUrl/$apiVersion/$phoneNumberId/messages';
  static String get templatesEndpoint =>
      '$baseUrl/$apiVersion/$businessAccountId/message_templates';
  static String get phoneNumberEndpoint =>
      '$baseUrl/$apiVersion/$phoneNumberId';
  static String get businessProfileEndpoint =>
      '$baseUrl/$apiVersion/$businessAccountId/whatsapp_business_profile';

  // ========================================
  // HTTP HEADERS
  // ========================================
  static Map<String, String> get headers => {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
      };

  // ========================================
  // UTILITY METHODS
  // ========================================

  /// Format phone number with country code
  static String formatPhoneNumber(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^\d]'), '');
    if (!cleaned.startsWith(defaultCountryCode)) {
      cleaned = '$defaultCountryCode$cleaned';
    }
    return cleaned;
  }

  /// Get template by name
  static Map<String, dynamic>? getTemplate(String templateName) {
    return templates[templateName];
  }

  /// Get pricing plan by name
  static Map<String, dynamic>? getPricingPlan(String planName) {
    return pricingPlans[planName];
  }

  /// Get auto-reply by key
  static String getAutoReply(String key) {
    return autoReplies[key] ?? autoReplies['default_response']!;
  }

  /// Check if template is approved
  static bool isTemplateApproved(String templateName) {
    final template = templates[templateName];
    return template?['status'] == 'APPROVED';
  }

  /// Get all approved templates
  static List<String> getApprovedTemplates() {
    return templates.entries
        .where((entry) => entry.value['status'] == 'APPROVED')
        .map((entry) => entry.key)
        .toList();
  }
}

// Instructions for getting your credentials:
/*
1. PHONE NUMBER ID:
   - Go to https://developers.facebook.com/
   - Select your app
   - Go to WhatsApp > API Setup
   - Copy the "Phone Number ID"

2. ACCESS TOKEN:
   - In the same API Setup page
   - Copy the "Temporary access token"
   - For production, generate a permanent token

3. WEBHOOK SETUP (Optional but recommended):
   - Go to WhatsApp > Configuration
   - Set webhook URL: https://your-domain.com/webhook
   - Set verify token: your_webhook_verify_token_here
   - Subscribe to messages events

4. TEMPLATE APPROVAL:
   - Go to WhatsApp > Message Templates
   - Create and submit templates for approval
   - "hello_world" is usually pre-approved for testing
*/
