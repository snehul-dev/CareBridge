using System;
using UserService.Application.Interfaces;

namespace UserService.Application.Services
{
    public sealed class ProfilePictureUrlProvider : IProfilePictureUrlProvider
    {
        private readonly string? _baseUrl;

        public ProfilePictureUrlProvider(string? baseUrl)
        {
            _baseUrl = string.IsNullOrWhiteSpace(baseUrl)
                ? null
                : baseUrl.Trim().TrimEnd('/');
        }

        public string Build(Guid userId, DateTime? version)
        {
            var path =
                $"/api/users/Users/{userId}/profile-picture?v={version?.Ticks ?? 0}";

            return _baseUrl is null ? path : $"{_baseUrl}{path}";
        }
    }
}
