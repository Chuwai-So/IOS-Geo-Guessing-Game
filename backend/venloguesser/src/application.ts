import {BootMixin} from '@loopback/boot';
import {ApplicationConfig} from '@loopback/core';
import {
  RestExplorerBindings,
  RestExplorerComponent,
} from '@loopback/rest-explorer';
import {RepositoryMixin} from '@loopback/repository';
import {RestApplication} from '@loopback/rest';
import {ServiceMixin} from '@loopback/service-proxy';
import path from 'path';
import {MySequence} from './sequence';
import {AuthenticationComponent, registerAuthenticationStrategy} from '@loopback/authentication';
import {MyUserService} from './services/user.service';
import {
  JWTAuthenticationStrategy
} from './jwt-strategy';
import {
  TokenServiceBindings,
  TokenServiceConstants,
  UserServiceBindings,
  PasswordHasherBindings,
} from './keys';
import {JWTService} from './services/jwt-service';
import {DbDataSource} from './datasources';
import {BcryptHasher} from './services/hash.password.bcryptjs';
import {PushNotificationService} from './services/notification.service';
//import {SecuritySchemeObject, ReferenceObject} from '@loopback/openapi-v3';



export {ApplicationConfig};

export class VenloguesserApplication extends BootMixin(
  ServiceMixin(RepositoryMixin(RestApplication)),
) {
  constructor(options: ApplicationConfig = {}) {
    super(options);

    // Set up the custom sequence
     this.sequence(MySequence);

     this.component(AuthenticationComponent);

    registerAuthenticationStrategy(this, JWTAuthenticationStrategy);

    this.dataSource(DbDataSource);

    this.bind(TokenServiceBindings.TOKEN_SECRET).to(TokenServiceConstants.TOKEN_SECRET_VALUE);
    this.bind(TokenServiceBindings.TOKEN_EXPIRES_IN).to(TokenServiceConstants.TOKEN_EXPIRES_IN_VALUE);
    this.bind(TokenServiceBindings.TOKEN_SERVICE).toClass(JWTService);
    this.bind(UserServiceBindings.USER_SERVICE).toClass(MyUserService);
    this.bind(PasswordHasherBindings.PASSWORD_HASHER).toClass(BcryptHasher);
    this.bind('services.PushNotificationService').toClass(PushNotificationService);

    this.addSecuritySpec();


    // Set up default home page
    this.static('/', path.join(__dirname, '../public'));

    // Customize @loopback/rest-explorer configuration here
    this.configure(RestExplorerBindings.COMPONENT).to({
      path: '/explorer',
    });
    this.component(RestExplorerComponent);

    this.projectRoot = __dirname;
    // Customize @loopback/boot Booter Conventions here
    this.bootOptions = {
      controllers: {
        // Customize ControllerBooter Conventions here
        dirs: ['controllers'],
        extensions: ['.controller.js'],
        nested: true,
      },
    };
  }
  addSecuritySpec(): void {
    this.api({
      openapi: '3.0.0',
      info: {title: 'Your API', version: '1.0.0'},
      paths: {},
      components: {
        securitySchemes: {
          // Define the security scheme for JWT
          jwt: {
            type: 'http',
            scheme: 'bearer',
            bearerFormat: 'JWT',
          },
        },
      },
      security: [
        {
          // Apply the security scheme globally
          jwt: [],
        },
      ],
      servers: [{url: '/'}],
    });
  }
}
