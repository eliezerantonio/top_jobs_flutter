import 'package:top_jobs_flutter/features/jobs/datasource/models/advertisement_model.dart';
import 'package:top_jobs_flutter/features/jobs/domain/entities/advertisement_job_entity.dart';

class AdvertisementMapper {
  static AdvertisementJobEntity toEntity(AdvertisementModel model) {
    return AdvertisementJobEntity(
      id: model.id,
      companyName: model.companyName,
      jobTitle: model.jobTitle,
      salaryRange: model.salaryRange,
      currency: model.currency,
      location: model.location,
      description: model.description,
      level: model.level,
      contractType: model.contractType,
      category: model.category,
      contact: model.contact,
      contactType: model.contactType,
      tags: model.tags,
    );
  }
}
