import 'package:flutter/material.dart'; import 'package:flutter_test/flutter_test.dart'; import 'package:darul_irfan_contributions/features/contributions/presentation/contribution_screen.dart';
void main(){testWidgets('renders one-time contribution form',(tester)async{await tester.pumpWidget(const MaterialApp(home:ContributionScreen()));expect(find.text('General contribution'),findsWidgets);});}

