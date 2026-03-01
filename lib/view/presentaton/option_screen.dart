import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_x/view/presentaton/scan_code_page.dart';
import 'package:qr_x/view/presentaton/genearte_code_page.dart';

class OptionScreen extends StatelessWidget {
	const OptionScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(
				title: const Text('Choose an option'),
				centerTitle: true,
				backgroundColor: Colors.teal,
			),
			body: Container(
				width: double.infinity,
				height: double.infinity,
				decoration: const BoxDecoration(
					gradient: LinearGradient(
						colors: [Color(0xFF00BFA5), Color(0xFF1DE9B6)],
						begin: Alignment.topLeft,
						end: Alignment.bottomRight,
					),
				),
				child: Center(
					child: Padding(
						padding: const EdgeInsets.symmetric(horizontal: 20.0),
						child: Column(
							mainAxisSize: MainAxisSize.min,
							children: [
								_OptionCard(
									icon: Icons.qr_code_scanner,
									title: 'Scan QR Code',
									subtitle: 'Scan QR codes using your camera',
									onTap: () => Get.to(() => const ScanCodePage()),
								),
								const SizedBox(height: 20),
								_OptionCard(
									icon: Icons.qr_code,
									title: 'Create QR Code',
									subtitle: 'Generate a QR code from text',
									onTap: () => Get.to(() => const GenearteCodePage()),
								),
							],
						),
					),
				),
			),
		);
	}
}

class _OptionCard extends StatelessWidget {
	final IconData icon;
	final String title;
	final String subtitle;
	final VoidCallback onTap;

	const _OptionCard({
		required this.icon,
		required this.title,
		required this.subtitle,
		required this.onTap,
	});

	@override
	Widget build(BuildContext context) {
		return Card(
			shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
			elevation: 6,
			child: InkWell(
				onTap: onTap,
				borderRadius: BorderRadius.circular(14),
				child: Padding(
					padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16),
					child: Row(
						children: [
							Container(
								decoration: BoxDecoration(
									color: Colors.teal.shade50,
									borderRadius: BorderRadius.circular(12),
								),
								padding: const EdgeInsets.all(12),
								child: Icon(icon, size: 36, color: Colors.teal),
							),
							const SizedBox(width: 16),
							Expanded(
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										Text(
											title,
											style: const TextStyle(
												fontSize: 18,
												fontWeight: FontWeight.bold,
												color: Colors.black87,
											),
										),
										const SizedBox(height: 6),
										Text(
											subtitle,
											style: const TextStyle(fontSize: 14, color: Colors.black54),
										),
									],
								),
							),
							const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black45),
						],
					),
				),
			),
		);
	}
}

