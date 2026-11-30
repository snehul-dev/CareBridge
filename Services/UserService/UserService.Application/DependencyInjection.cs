using AutoMapper;
using FluentValidation;
using Microsoft.Extensions.DependencyInjection;
using System;
using System.Collections.Generic;
using System.Reflection;
using System.Text;
using UserService.Application.Interfaces;
using UserService.Application.Mappings;
using UserService.Application.Services;
using UserService.Application.Validators;

namespace UserService.Application
{
    public static  class DependencyInjection
    {
      public static IServiceCollection AddApplication(
          this IServiceCollection services
          )
        {
            services.AddValidatorsFromAssemblyContaining<RegisterPatientValidator>();
            services.AddValidatorsFromAssemblyContaining<RegisterDoctorValidator>();
            services.AddValidatorsFromAssemblyContaining<RegisterLabValidator>();

            services.AddScoped<ILabService, LabService>();
            services.AddScoped<IAdminService, AdminService>();
            

            services.AddAutoMapper(
                (serviceProvider, configuration) =>
                    configuration.AddProfile(
                        new UserMappingProfile(
                            serviceProvider.GetRequiredService<
                                IProfilePictureUrlProvider>())),
                Array.Empty<Assembly>());


            return services;
        }
    }
}
