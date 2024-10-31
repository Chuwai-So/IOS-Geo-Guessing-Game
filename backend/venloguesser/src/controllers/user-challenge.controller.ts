import {
  Count,
  CountSchema,
  Filter,
  repository,
  Where,
} from '@loopback/repository';
import {
  del,
  get,
  getModelSchemaRef,
  getWhereSchemaFor,
  param,
  patch,
  post,
  requestBody,
} from '@loopback/rest';
import {
  User,
  Challenge,
} from '../models';
import {UserRepository} from '../repositories';

export class UserChallengeController {
  constructor(
    @repository(UserRepository) protected userRepository: UserRepository,
  ) { }

  @get('/users/{id}/challenges', {
    responses: {
      '200': {
        description: 'Array of User has many Challenge',
        content: {
          'application/json': {
            schema: {type: 'array', items: getModelSchemaRef(Challenge)},
          },
        },
      },
    },
  })
  async find(
    @param.path.number('id') id: number,
    @param.query.object('filter') filter?: Filter<Challenge>,
  ): Promise<Challenge[]> {
    return this.userRepository.challenges(id).find(filter);
  }

  @post('/users/{id}/challenges', {
    responses: {
      '200': {
        description: 'User model instance',
        content: {'application/json': {schema: getModelSchemaRef(Challenge)}},
      },
    },
  })
  async create(
    @param.path.number('id') id: typeof User.prototype.id,
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Challenge, {
            title: 'NewChallengeInUser',
            exclude: ['id'],
            optional: ['userId']
          }),
        },
      },
    }) challenge: Omit<Challenge, 'id'>,
  ): Promise<Challenge> {
    return this.userRepository.challenges(id).create(challenge);
  }

  @patch('/users/{id}/challenges', {
    responses: {
      '200': {
        description: 'User.Challenge PATCH success count',
        content: {'application/json': {schema: CountSchema}},
      },
    },
  })
  async patch(
    @param.path.number('id') id: number,
    @requestBody({
      content: {
        'application/json': {
          schema: getModelSchemaRef(Challenge, {partial: true}),
        },
      },
    })
    challenge: Partial<Challenge>,
    @param.query.object('where', getWhereSchemaFor(Challenge)) where?: Where<Challenge>,
  ): Promise<Count> {
    return this.userRepository.challenges(id).patch(challenge, where);
  }

  @del('/users/{id}/challenges', {
    responses: {
      '200': {
        description: 'User.Challenge DELETE success count',
        content: {'application/json': {schema: CountSchema}},
      },
    },
  })
  async delete(
    @param.path.number('id') id: number,
    @param.query.object('where', getWhereSchemaFor(Challenge)) where?: Where<Challenge>,
  ): Promise<Count> {
    return this.userRepository.challenges(id).delete(where);
  }
}
