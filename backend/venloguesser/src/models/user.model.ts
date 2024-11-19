import {Entity, model, property, hasMany} from '@loopback/repository';
import {Challenge} from './challenge.model';

@model()
export class User extends Entity {
  @property({
    type: 'number',
    id: true,
    generated: true,
  })
  id?: number;

  @property({
    type: 'string',
    required: true,
    index: {unique: true},
  })
  email: string;

  @property({
    type: 'string',
    required: true,
  })
  username: string;

  @property({
    type: 'string',
    required: true,
    hidden: true,
  })
  password: string;

  @property({
    type: 'number',
    default: 0,
  })
  highest_score?: number;

  @property({
    type: 'string',
    default: false,
  })
  profile_pic_url?: string;

  @property({
    type: 'boolean',
    default: false,
  })
  is_admin?: boolean;

  @hasMany(() => Challenge)
  challenges: Challenge[];

  constructor(data?: Partial<User>) {
    super(data);
  }
}

export interface UserRelations {
  // describe navigational properties here
}

export type UserWithRelations = User & UserRelations;
