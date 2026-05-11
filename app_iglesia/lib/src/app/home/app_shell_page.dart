import 'package:app_iglesia/src/app/demo/app_demo_seed.dart';
import 'package:app_iglesia/src/core/access/app_role.dart';
import 'package:app_iglesia/src/core/access/module_key.dart';
import 'package:app_iglesia/src/features/auth/domain/entities/app_user.dart';
import 'package:app_iglesia/src/features/auth/presentation/pages/email_verification_page.dart';
import 'package:app_iglesia/src/features/dashboard/presentation/pages/main_dashboard_page.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_configuration.dart';
import 'package:app_iglesia/src/features/organization/domain/entities/organization_registration_draft.dart';
import 'package:app_iglesia/src/features/organization/presentation/pages/organization_registration_page.dart';
import 'package:app_iglesia/src/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter/material.dart';

enum AppFlowStage {
  onboarding,
  organizationRegistration,
  emailVerification,
  dashboard,
}

class AppShellPage extends StatefulWidget {
  const AppShellPage({super.key});

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> {
  late OrganizationConfiguration _configuration;
  late OrganizationRegistrationDraft _registrationDraft;
  late AppUser _currentUser;
  AppFlowStage _stage = AppFlowStage.onboarding;

  @override
  void initState() {
    super.initState();
    _configuration = AppDemoSeed.configuration;
    _registrationDraft = AppDemoSeed.registrationDraft;
    _currentUser = AppDemoSeed.users.first;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      child: KeyedSubtree(
        key: ValueKey(_stage),
        child: switch (_stage) {
          AppFlowStage.onboarding => OnboardingPage(
            onContinue: () {
              setState(() {
                _stage = AppFlowStage.organizationRegistration;
              });
            },
          ),
          AppFlowStage.organizationRegistration => OrganizationRegistrationPage(
            initialDraft: _registrationDraft,
            onSubmit: _handleRegistration,
          ),
          AppFlowStage.emailVerification => EmailVerificationPage(
            email: _registrationDraft.adminEmail,
            onVerified: (_) {
              setState(() {
                _stage = AppFlowStage.dashboard;
              });
            },
          ),
          AppFlowStage.dashboard => MainDashboardPage(
            configuration: _configuration,
            currentUser: _currentUser,
            availableUsers: AppDemoSeed.users,
            reports: AppDemoSeed.reports,
            followers: AppDemoSeed.followers,
            notifications: AppDemoSeed.notifications,
            onUserChanged: (user) {
              setState(() {
                _currentUser = user;
              });
            },
            onRoleToggle: _toggleRole,
            onModuleToggle: _toggleModule,
          ),
        },
      ),
    );
  }

  void _handleRegistration(OrganizationRegistrationDraft draft) {
    setState(() {
      _registrationDraft = draft;
      _configuration = _configuration.copyWith(
        name: draft.organizationName,
        kind: draft.kind,
        adminEmail: draft.adminEmail,
        headline: AppDemoSeed.headlineForKind(draft.kind),
      );
      _stage = AppFlowStage.emailVerification;
    });
  }

  void _toggleRole(AppRole role, bool isEnabled) {
    setState(() {
      final roles = [..._configuration.activeRoles];

      if (isEnabled) {
        if (!roles.contains(role)) {
          roles.add(role);
        }
      } else {
        roles.remove(role);
      }

      roles.sort((a, b) => b.hierarchyLevel.compareTo(a.hierarchyLevel));
      _configuration = _configuration.copyWith(activeRoles: roles);
    });
  }

  void _toggleModule(ModuleKey module, bool isEnabled) {
    setState(() {
      final modules = [..._configuration.activeModules];

      if (isEnabled) {
        if (!modules.contains(module)) {
          modules.add(module);
        }
      } else {
        modules.remove(module);
      }

      modules.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      _configuration = _configuration.copyWith(activeModules: modules);
    });
  }
}
