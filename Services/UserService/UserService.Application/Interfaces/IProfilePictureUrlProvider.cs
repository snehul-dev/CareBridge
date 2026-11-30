using System;

namespace UserService.Application.Interfaces
{
    public interface IProfilePictureUrlProvider
    {
        string Build(Guid userId, DateTime? version);
    }
}
