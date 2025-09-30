import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/models/device_model.dart';
import '../../../core/services/api_service.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
          // Professional Header with Stats and Quick Actions
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(AppDimensions.radiusXL),
                bottomRight: Radius.circular(AppDimensions.radiusXL),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Device Manager Pro',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Obx(() => Text(
                          '${controller.devices.length} devices • REST API',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        )),
                      ],
                    ),
                    GestureDetector(
                      onTap: controller.showLogoutDialog,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.logout,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.paddingL),

                // Quick Action Buttons Row
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.add_circle,
                        label: 'Create',
                        onTap: controller.toggleCreateForm,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingM),
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.filter_list,
                        label: 'Filter',
                        onTap: () => _showFilterDialog(context),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingM),
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.search,
                        label: 'Search',
                        onTap: () => _showSearchDialog(context),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.paddingM),
                    Expanded(
                      child: _buildQuickActionButton(
                        icon: Icons.refresh,
                        label: 'Refresh',
                        onTap: controller.refreshDevices,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // API Operations Status Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingL,
              vertical: AppDimensions.paddingS,
            ),
            color: Colors.grey.shade100,
            child: Row(
              children: [
                Icon(Icons.api, size: 16, color: Colors.grey.shade600),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'REST API: https://api.restful-api.dev/objects',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontFamily: 'monospace',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Obx(() => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: controller.isLoading.value ? Colors.orange : Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    controller.isLoading.value ? 'LOADING' : 'CONNECTED',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )),
              ],
            ),
          ),

          // Create Form (Collapsible with Animation)
          Obx(() => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: controller.showCreateForm.value ? null : 0,
            child: controller.showCreateForm.value
              ? _buildAdvancedCreateForm()
              : const SizedBox.shrink(),
          )),

          // Device List with Advanced Features
          Container(
            height: MediaQuery.of(context).size.height * 0.6, // Fixed height for scrollable content
            child: Obx(() {
              if (controller.isLoading.value && controller.devices.isEmpty) {
                return _buildLoadingState();
              }

              if (controller.errorMessage.value.isNotEmpty && controller.devices.isEmpty) {
                return _buildErrorState();
              }

              if (controller.devices.isEmpty) {
                return _buildEmptyState();
              }

              return _buildDeviceList();
            }),
          ),
        ],
          ),
        ),
      ),
    );
  }

  // Quick Action Button Widget
  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Advanced Create Form with Professional Design
  Widget _buildAdvancedCreateForm() {
    return Container(
      margin: const EdgeInsets.all(AppDimensions.paddingM),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(Get.context!).size.height * 0.7, // Limit height to 70% of screen
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Form Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.paddingL),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary.withOpacity(0.1), Colors.transparent],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppDimensions.radiusL),
                topRight: Radius.circular(AppDimensions.radiusL),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Create New Device',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'POST /objects - Add device to API',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: controller.toggleCreateForm,
                  icon: const Icon(Icons.close),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                  ),
                ),
              ],
            ),
          ),

          // Scrollable Form Content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingL),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                  // Device Name Field
                  TextFormField(
                    controller: controller.nameController,
                    decoration: InputDecoration(
                      labelText: 'Device Name *',
                      hintText: 'e.g., iPhone 15 Pro Max',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                      ),
                      prefixIcon: const Icon(Icons.devices),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                    ),
                    validator: controller.validateName,
                  ),
                  const SizedBox(height: AppDimensions.paddingM),

                  // Price and Color Row
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: controller.priceController,
                          decoration: InputDecoration(
                            labelText: 'Price (USD)',
                            hintText: '999.99',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                            ),
                            prefixIcon: const Icon(Icons.attach_money),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                          keyboardType: TextInputType.number,
                          validator: controller.validatePrice,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingM),
                      Expanded(
                        child: TextFormField(
                          controller: controller.colorController,
                          decoration: InputDecoration(
                            labelText: 'Color',
                            hintText: 'Space Black',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                            ),
                            prefixIcon: const Icon(Icons.palette),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.paddingM),

                  // Capacity and Description Row
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: controller.capacityController,
                          decoration: InputDecoration(
                            labelText: 'Capacity',
                            hintText: '256 GB',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                            ),
                            prefixIcon: const Icon(Icons.storage),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingM),
                      Expanded(
                        child: TextFormField(
                          controller: controller.descriptionController,
                          decoration: InputDecoration(
                            labelText: 'Description',
                            hintText: 'Latest model',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                            ),
                            prefixIcon: const Icon(Icons.description),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.paddingL),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: controller.toggleCreateForm,
                          icon: const Icon(Icons.cancel),
                          label: const Text('Cancel'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.paddingM),
                      Expanded(
                        flex: 2,
                        child: Obx(() => ElevatedButton.icon(
                          onPressed: controller.isLoading.value ? null : controller.createDevice,
                          icon: controller.isLoading.value
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.add_circle),
                          label: Text(controller.isLoading.value ? 'Creating...' : 'Create Device'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                            ),
                          ),
                        )),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ),
        ],
      ),
    );
  }

  // Loading State Widget
  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Loading devices...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Fetching data from REST API',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  // Error State Widget
  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red.shade400,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Failed to load devices',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.red.shade500,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: controller.loadDevices,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Empty State Widget
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.devices_other,
                size: 64,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'No devices found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Create your first device or load from API',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: controller.toggleCreateForm,
                  icon: const Icon(Icons.add),
                  label: const Text('Create Device'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: controller.loadDevices,
                  icon: const Icon(Icons.download),
                  label: const Text('Load All'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Device List Widget
  Widget _buildDeviceList() {
    return RefreshIndicator(
      onRefresh: controller.refreshDevices,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppDimensions.paddingM),
        itemCount: controller.devices.length,
        itemBuilder: (context, index) {
          final device = controller.devices[index];
          return _buildAdvancedDeviceCard(device, context);
        },
      ),
    );
  }

  // Advanced Device Card with Professional Design
  Widget _buildAdvancedDeviceCard(DeviceModel device, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        onTap: () => _showDeviceDetails(device, context),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row with Device Name and Actions
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.smartphone,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'ID: ${device.id}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                  fontFamily: 'monospace',
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                            if (!_canModifyDevice(device.id)) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade100,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.orange.shade300),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.lock, size: 10, color: Colors.orange.shade700),
                                    const SizedBox(width: 2),
                                    Text(
                                      'READ-ONLY',
                                      style: TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.orange.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        if (_canModifyDevice(device.id)) {
                          _showEditDialog(device, context);
                        } else {
                          _showRestrictionMessage('Edit');
                        }
                      } else if (value == 'delete') {
                        if (_canModifyDevice(device.id)) {
                          _showDeleteConfirmation(device, context);
                        } else {
                          _showRestrictionMessage('Delete');
                        }
                      } else if (value == 'details') {
                        _showDeviceDetails(device, context);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'details',
                        child: Row(
                          children: [
                            Icon(Icons.info, color: Colors.blue),
                            SizedBox(width: 8),
                            Text('View Details'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(
                              Icons.edit,
                              color: _canModifyDevice(device.id) ? Colors.orange : Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Edit Device',
                              style: TextStyle(
                                color: _canModifyDevice(device.id) ? null : Colors.grey,
                              ),
                            ),
                            if (!_canModifyDevice(device.id)) ...[
                              const SizedBox(width: 4),
                              Icon(Icons.lock, size: 14, color: Colors.grey.shade500),
                            ],
                          ],
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete,
                              color: _canModifyDevice(device.id) ? Colors.red : Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Delete',
                              style: TextStyle(
                                color: _canModifyDevice(device.id) ? Colors.red : Colors.grey,
                              ),
                            ),
                            if (!_canModifyDevice(device.id)) ...[
                              const SizedBox(width: 4),
                              Icon(Icons.lock, size: 14, color: Colors.grey.shade500),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              if (device.data != null) ...[
                const SizedBox(height: AppDimensions.paddingM),
                // Device Properties
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (device.data!['price'] != null)
                      _buildPropertyChip(
                        label: device.displayPrice,
                        color: Colors.green,
                        icon: Icons.attach_money,
                      ),
                    if (device.displayColor != 'Color not specified')
                      _buildPropertyChip(
                        label: device.displayColor,
                        color: Colors.blue,
                        icon: Icons.palette,
                      ),
                    if (device.displayCapacity != 'Capacity not specified')
                      _buildPropertyChip(
                        label: device.displayCapacity,
                        color: Colors.orange,
                        icon: Icons.storage,
                      ),
                    if (device.data!['description'] != null)
                      _buildPropertyChip(
                        label: device.data!['description'].toString(),
                        color: Colors.purple,
                        icon: Icons.description,
                      ),
                  ],
                ),
              ],

              const SizedBox(height: AppDimensions.paddingM),
              // Action Buttons Row
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _showDeviceDetails(device, context),
                      icon: const Icon(Icons.visibility, size: 16),
                      label: const Text('View'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        side: BorderSide(color: Colors.blue.shade300),
                        foregroundColor: Colors.blue.shade600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _canModifyDevice(device.id)
                        ? () => _showEditDialog(device, context)
                        : () => _showRestrictionMessage('Edit'),
                      icon: Icon(
                        _canModifyDevice(device.id) ? Icons.edit : Icons.lock,
                        size: 16,
                      ),
                      label: const Text('Edit'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        side: BorderSide(
                          color: _canModifyDevice(device.id)
                            ? Colors.orange.shade300
                            : Colors.grey.shade300,
                        ),
                        foregroundColor: _canModifyDevice(device.id)
                          ? Colors.orange.shade600
                          : Colors.grey.shade500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _canModifyDevice(device.id)
                        ? () => _showDeleteConfirmation(device, context)
                        : () => _showRestrictionMessage('Delete'),
                      icon: Icon(
                        _canModifyDevice(device.id) ? Icons.delete : Icons.lock,
                        size: 16,
                      ),
                      label: const Text('Delete'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        side: BorderSide(
                          color: _canModifyDevice(device.id)
                            ? Colors.red.shade300
                            : Colors.grey.shade300,
                        ),
                        foregroundColor: _canModifyDevice(device.id)
                          ? Colors.red.shade600
                          : Colors.grey.shade500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Property Chip Widget
  Widget _buildPropertyChip({
    required String label,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Search Dialog for Single Device (GET /objects/{id})
  void _showSearchDialog(BuildContext context) {
    final TextEditingController idController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            Icon(Icons.search, color: AppColors.primary),
            const SizedBox(width: 8),
            const Text('Get Single Device'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'GET /objects/{id}',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: idController,
              decoration: const InputDecoration(
                labelText: 'Device ID',
                hintText: 'e.g., 7',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.tag),
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (idController.text.isNotEmpty) {
                Get.back();
                try {
                  controller.isLoading.value = true;
                  final device = await ApiService.getDevice(idController.text);
                  controller.devices.clear();
                  controller.devices.add(device);
                  Get.snackbar(
                    'Success',
                    'Device loaded successfully',
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                  );
                } catch (e) {
                  Get.snackbar(
                    'Error',
                    'Failed to load device: $e',
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                } finally {
                  controller.isLoading.value = false;
                }
              }
            },
            child: const Text('Search'),
          ),
        ],
      ),
    );
  }

  // Filter Dialog for Multiple IDs (GET /objects?id=3&id=5&id=10)
  void _showFilterDialog(BuildContext context) {
    final TextEditingController idsController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            Icon(Icons.filter_list, color: AppColors.primary),
            const SizedBox(width: 8),
            const Text('Filter by IDs'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'GET /objects?id=3&id=5&id=10',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: idsController,
              decoration: const InputDecoration(
                labelText: 'Device IDs',
                hintText: 'e.g., 3,5,10',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
                helperText: 'Separate multiple IDs with commas',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (idsController.text.isNotEmpty) {
                Get.back();
                final ids = idsController.text.split(',').map((e) => e.trim()).toList();
                await controller.getDevicesByIds(ids);
              }
            },
            child: const Text('Filter'),
          ),
        ],
      ),
    );
  }

  // Edit Dialog for Update Device (PUT /objects/{id})
  void _showEditDialog(DeviceModel device, BuildContext context) {
    final nameController = TextEditingController(text: device.name);
    final priceController = TextEditingController(
      text: device.data?['price']?.toString() ?? '',
    );
    final colorController = TextEditingController(
      text: device.data?['color']?.toString() ?? '',
    );
    final capacityController = TextEditingController(
      text: device.data?['capacity']?.toString() ?? '',
    );

    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            Icon(Icons.edit, color: AppColors.primary),
            const SizedBox(width: 8),
            const Text('Edit Device'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PUT /objects/${device.id}',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Device Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.devices),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(
                  labelText: 'Price',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: colorController,
                decoration: const InputDecoration(
                  labelText: 'Color',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.palette),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: capacityController,
                decoration: const InputDecoration(
                  labelText: 'Capacity',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.storage),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();

              Map<String, dynamic> deviceData = {};
              if (priceController.text.isNotEmpty) {
                deviceData['price'] = double.tryParse(priceController.text) ?? 0.0;
              }
              if (colorController.text.isNotEmpty) {
                deviceData['color'] = colorController.text;
              }
              if (capacityController.text.isNotEmpty) {
                deviceData['capacity'] = capacityController.text;
              }

              final updatedDevice = DeviceModel(
                id: device.id,
                name: nameController.text,
                data: deviceData.isNotEmpty ? deviceData : null,
              );

              await controller.updateDevice(updatedDevice);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeviceDetails(DeviceModel device, BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXL),
        ),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.3,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(AppDimensions.paddingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.paddingL),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      device.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.paddingM),
              Text(
                'Device ID: ${device.id}',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              const SizedBox(height: AppDimensions.paddingL),
              if (device.data != null) ...[
                const Text(
                  'Device Details',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.paddingM),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: device.data!.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppDimensions.paddingS),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 100,
                              child: Text(
                                '${entry.key}:',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                entry.value.toString(),
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ] else ...[
                const Center(
                  child: Text(
                    'No additional details available',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(DeviceModel device, BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Device'),
        content: Text('Are you sure you want to delete "${device.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteDevice(device);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to check if device can be edited/deleted
  bool _canModifyDevice(String deviceId) {
    try {
      final id = int.parse(deviceId);
      return id > 13; // IDs 1-13 cannot be modified
    } catch (e) {
      return true; // If ID is not a number, assume it can be modified
    }
  }

  // Show restriction message for IDs 1-13
  void _showRestrictionMessage(String operation) {
    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            Icon(Icons.info, color: Colors.orange.shade600),
            const SizedBox(width: 8),
            Text('Cannot $operation Device'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Devices with IDs 1-13 cannot be ${operation.toLowerCase()}d.',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.blue.shade600, size: 16),
                      const SizedBox(width: 8),
                      const Text(
                        'How to modify devices:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '1. Create a new device using POST request\n'
                    '2. Use the new generated ID for PUT/DELETE operations\n'
                    '3. Only user-created devices can be modified',
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Got it'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.toggleCreateForm();
            },
            child: const Text('Create New Device'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
        ],
      ),
    );
  }
}
