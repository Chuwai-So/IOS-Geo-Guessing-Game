import {inject, Getter} from '@loopback/core';
import {DefaultCrudRepository, repository, HasManyRepositoryFactory} from '@loopback/repository';
import {DbDataSource} from '../datasources';
import {User, UserRelations, Challenge} from '../models';
import {ChallengeRepository} from './challenge.repository';

export class UserRepository extends DefaultCrudRepository<
  User,
  typeof User.prototype.id,
  UserRelations
> {

  public readonly challenges: HasManyRepositoryFactory<Challenge, typeof User.prototype.id>;

  constructor(
    @inject('datasources.db') dataSource: DbDataSource, @repository.getter('ChallengeRepository') protected challengeRepositoryGetter: Getter<ChallengeRepository>,
  ) {
    super(User, dataSource);
    this.challenges = this.createHasManyRepositoryFactoryFor('challenges', challengeRepositoryGetter,);
    this.registerInclusionResolver('challenges', this.challenges.inclusionResolver);
  }
}
