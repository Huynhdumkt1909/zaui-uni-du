import { Router } from 'express';
import categoriesRouter from './categories';
import scheduleRouter from './schedule';
import profileRouter from './profile';
import newsRouter from './news';
import videosRouter from './videos';
import scholarshipRouter from './scholarship';

const router = Router();

router.use('/categories', categoriesRouter);
router.use('/schedule', scheduleRouter);
router.use('/profile', profileRouter);
router.use('/news', newsRouter);
router.use('/videos', videosRouter);
router.use('/scholarship', scholarshipRouter);

export default router;
