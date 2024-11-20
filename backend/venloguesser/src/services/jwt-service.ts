import {TokenService} from '@loopback/authentication';
import {UserProfile, securityId} from '@loopback/security';
import {inject} from '@loopback/core';
import {TokenServiceBindings} from '@loopback/authentication-jwt';
import * as jwt from 'jsonwebtoken';


export class JWTService implements TokenService{
  @inject(TokenServiceBindings.TOKEN_SERVICE)
  private jwtSecret: string;

  @inject(TokenServiceBindings.TOKEN_EXPIRES_IN)
  private jwtExpiresIn: string;

  async generateToken(userProfile: UserProfile): Promise<string> {
    if (!userProfile) {
      throw new Error('Error generating token: userProfile is null');
    }
    const token = jwt.sign(userProfile, this.jwtSecret, {
      expiresIn: Number(this.jwtExpiresIn),
    });
    return token;
  }

  async verifyToken(token: string): Promise<UserProfile> {
    if (!token) {
      throw new Error('Error verifying token: token is null');
    }

    try {
      const decodedToken = jwt.verify(token, this.jwtSecret) as jwt.JwtPayload;
      const userProfile: UserProfile = Object.assign(
        {[securityId]: '', name: ''},
        decodedToken
      );
      return userProfile;
    } catch (err) {
      throw new Error(`Error verifying token: ${err.message}`);
    }

}
}