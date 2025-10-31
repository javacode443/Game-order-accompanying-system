import { Router } from 'express'
import UsersController from './Users'
import FileController from './File'
import ConfigController from './Config'
import CommonController from './Common'
import YonghuController from './Yonghu'
import PeiwanyonghuController from './Peiwanyonghu'
import LeixingController from './Leixing'
import YouxiliebiaoController from './Youxiliebiao'
import PeiwanyuyuedingdanController from './Peiwanyuyuedingdan'
import MenuController from './Menu'

export default ({ config, db }) => {
	let api = Router()

	api.use('/users', UsersController({ config, db }))

	api.use('/file', FileController({ config, db }))

	api.use('/config', ConfigController({ config, db }))

	api.use('/', CommonController({ config, db }))

	api.use('/config', ConfigController({ config, db }))

	api.use('/users', UsersController({ config, db }))

	api.use('/yonghu', YonghuController({ config, db }))

	api.use('/peiwanyonghu', PeiwanyonghuController({ config, db }))

	api.use('/leixing', LeixingController({ config, db }))

	api.use('/youxiliebiao', YouxiliebiaoController({ config, db }))

	api.use('/peiwanyuyuedingdan', PeiwanyuyuedingdanController({ config, db }))

	api.use('/menu', MenuController({ config, db }))

	return api
}
