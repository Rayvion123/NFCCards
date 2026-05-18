import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_business_card/models/business_model.dart';
import 'package:digital_business_card/models/digital_model.dart';
import 'package:digital_business_card/models/event_model.dart';
import 'package:digital_business_card/models/influencer_model.dart';
import 'package:digital_business_card/models/pet_model.dart';
import 'package:digital_business_card/models/venue_model.dart';
import 'package:digital_business_card/provider/card_list_provider.dart';
import 'package:digital_business_card/routes.dart';
import 'package:digital_business_card/view/base_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import '../enums/card_type.dart';
import '../models/review_model.dart';
import '../widgets/common_appbar.dart';

class CardsListView extends StatelessWidget {
  final CardType cardType;

  const CardsListView({super.key, required this.cardType});

  @override
  Widget build(BuildContext context) {
    return BaseView<CardListProvider>(
      onModelReady: (model) {
        model.type = cardType;
        model.fetchInitial();
      },
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FB),
          appBar: CommonAppBar(title: provider.getTitle(cardType)),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  onChanged: provider.setSearch,
                  decoration: InputDecoration(
                    hintText: "Search by name, email or mobile...",
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF64748B),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                  ),
                ),
              ),

              /// 📄 LIST SECTION
              Expanded(
                child: provider.isLoading && provider.list.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : provider.list.isEmpty
                    ? const Center(child: Text('No Data Found'))
                    : Column(
                        children: [
                          /// Record Count
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "${provider.list.length} records found",
                                style: const TextStyle(
                                  color: Color(0xFF64748B),
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),

                          /// List
                          Expanded(
                            child: ListView.builder(
                              controller: provider.scrollController,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              itemCount: provider.list.length,
                              itemBuilder: (context, index) {
                                Map<String, dynamic> data =
                                    provider.list[index].data()
                                        as Map<String, dynamic>;

                                return _buildContactCard(
                                  context,
                                  data,
                                  provider.list[index]
                                      as DocumentSnapshot<Map<String, dynamic>>,
                                  provider,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Contact Card
  Widget _buildContactCard(
      BuildContext context,
      Map<String, dynamic> data,
      DocumentSnapshot<Map<String, dynamic>> doc,
      CardListProvider provider,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12,left: 16,right: 16),
      child: Slidable(
        key: ValueKey(doc.id),

        // 👉 Right side actions
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          children: [
            SlidableAction(
              borderRadius: BorderRadius.circular(12),
              onPressed: (c) async {
                final confirm = await showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Delete"),
                    content: Text("Are you sure?"),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: Text("Cancel")),
                      TextButton(onPressed: () => Navigator.pop(context, true), child: Text("Delete")),
                    ],
                  ),
                );

                if (confirm == true) {
                  await provider.deleteCard(cardType, doc.id);
                }
              },
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Delete',
            ),
          ],
        ),

        child: GestureDetector(
          onTap: () async {
            Object? model;
            String? route;

            switch (cardType) {
              case CardType.business:
                model = BusinessModel.fromFirestore(doc);
                route = AppPaths.createBusinessCardView;
                break;

              case CardType.pet:
                model = PetModel.fromFirestore(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                );
                route = AppPaths.createPetInfo;
                break;

              case CardType.influencer:
                model = InfluencerModel.fromFirestore(doc);
                route = AppPaths.createInfluencerCardView;
                break;

              case CardType.venue:
                model = VenueModel.fromFirestore(doc);
                route = AppPaths.createVenueInfoView;
                break;

              case CardType.event:
                model = EventModel.fromFirestore(doc);
                route = AppPaths.createEventFlyerView;
                break;

              case CardType.digital:
                model = DigitalModel.fromJson(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                );
                route = AppPaths.createLinksView;
                break;

              case CardType.review:
                model = ReviewModel.fromMap(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                );
                route = AppPaths.createReviewCardView;
                break;
            }

            context.pushNamed(route, extra: model).then((value) {
              provider.updateInfo(cardType, doc.id);
            });
          },
          child: Container(

            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                _buildInfoItem(
                  icon: Icons.person_outline,
                  iconBgColor: const Color(0xFFEFF6FF),
                  iconColor: const Color(0xFF3B82F6),
                  label: "Name",
                  value:
                  data['name'] ??
                      data['businessName'] ??
                      data['eventName'] ??
                      data['venueName'] ??
                      data['ownerName'] ??
                      '',
                ),
                _buildInfoItem(
                  icon: Icons.mail_outline,
                  iconBgColor: const Color(0xFFF0FDF4),
                  iconColor: const Color(0xFF22C55E),
                  label: "Email",
                  value: data['email'] ?? '',
                ),
                _buildInfoItem(
                  icon: Icons.phone_outlined,
                  iconBgColor: const Color(0xFFF5F3FF),
                  iconColor: const Color(0xFF8B5CF6),
                  label: "Contact",
                  value:
                  data['contact'] ??
                      data['mobile'] ??
                      data['contactNumber'] ??
                      '',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 🔹 Info Item
  Widget _buildInfoItem({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
