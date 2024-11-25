import {BindingKey} from '@loopback/core';
import {UserService, TokenService} from '@loopback/authentication';
import {PasswordHasher} from './services/hash.password.bcryptjs';
import {User} from './models';
import {Credentials} from './repositories';

export namespace TokenServiceConstants {
  export const TOKEN_SECRET_VALUE = 'my-jwt-secret';
  export const TOKEN_EXPIRES_IN_VALUE = '6000000000';
}

export namespace TokenServiceBindings {
  export const TOKEN_SECRET = BindingKey.create<string>('authentication.jwt.secret');
  export const TOKEN_EXPIRES_IN = BindingKey.create<string>('authentication.jwt.expires.in');
  export const TOKEN_SERVICE = BindingKey.create<TokenService>('services.jwt.service');
}
  export namespace PasswordHasherBindings {
    export const PASSWORD_HASHER = BindingKey.create<PasswordHasher>('services.hasher');
  }

  export namespace UserServiceBindings {
    export const USER_SERVICE = BindingKey.create<UserService<User, Credentials>>('services.user.service');
  }
