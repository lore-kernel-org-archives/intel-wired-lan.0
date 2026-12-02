Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A98606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 23:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HfNlkQtG;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mp3L/rOZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96CFC509C2;
	Wed,  2 Dec 2026 23:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sC2heumYPvFM; Wed,  2 Dec 2026 23:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 678D1509B5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796252885;
	b=n95+EAJqEdWLGXBv/PaP94Lb8uw9XZqOqcBUz94xkura9jR1GC5wbHWoBX91sBzio9vF
	 i3HHRxZ6Xi+Q7dWFTUvSKRhYa9zcMunK4Xv/JxWamn12KOVdG+z1wHJQR9WLr4oFuR7UX
	 nAEBdx3y46Es09lPdhG8wOL1X+8Ou7mDcavPYzTSR0nU6PPRfiPMihGv9UUZlIdsiFBnn
	 D6JYuCFATZwk1NUNqAeZXHYVRt1aaWt3rwAlSXbffrBDCqitg5alykbfF6vBp5/yzN0iZ
	 lVQeAOSU6ReTrHxgbC8o6Vu7aT7y60uzG1T4WaF4YAPpzFLdYOOf1jinsn5IpYsNeBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796252885;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Cuxz4ZpHqTaxXV7rKCAKYhPOLHSeGj6I/EhXwip2SnE=;
	b=CIcEQ+pO6tle2sygN7Y41l6xTQMGDMuPL9AUofGxYiWcjYTKntKvsldpOg6ucMnjbv9D
	 o+8Bxs1uksHOYYFEQVbyIlYZvrV/7ml+6Tym1LQM1d6i6U/donv7x1/jqpg+pP40Snc6i
	 OAHNWF1Cx5Jl9AI8zi0SnWHtX+inV+FCORjDj3XppYqtCPW3SP/siPzZV9qquaX08MzIG
	 SVRZmnvQPaygQRfU0a5M271pemukIwQfFB9Xyj/09yvS4kooxPdYrd0sXFvs7nTPDwQOG
	 CsOleABzq6SFWsHTl0YxvEcmN+z810qEwbXpxKJoSy7l0AiCwjHTZP9HxIgEETmXstw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796252885;
	bh=Cuxz4ZpHqTaxXV7rKCAKYhPOLHSeGj6I/EhXwip2SnE=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HfNlkQtGLpRH1WfI6+QAtaJNJBIIBrXNP1JZtrBirm9qruVXwrqAbSkkGjVgOovdX
	 MKoOVutwoZL1GPybaXur2DmnxvO7p+Caqj3ZBfVEnUd6w904BG6hGPe869ezPcZ4l/
	 GevOD1m8Z9lNkji2DpKhRni6N7p0f8SFXHoymMTQRD7z9cFS2V/fvtNlxlJfDKUVdN
	 N8IaaMUe1ULP6Oxazxqsjj+mshqlzo5w03YTgzz8roOm5iCFec6pvJB/B0fTCV8z9c
	 7we0EMAehL72PQSfdu5lhywu5heNGWRPfHhkdEP9QA5P88clGsxFce5flzmPOcgmTh
	 Q9vmu3Dqh8I7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 678D1509B5;
	Wed,  2 Dec 2026 23:08:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D7E439B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:08:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F441871D5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:08:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Ss6lqzWf6wL for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 23:08:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4A7B871D1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=david.m.ertman@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Mp3L/rOZ
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C4A7B871D1
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796252883; x=1827788883;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Cuxz4ZpHqTaxXV7rKCAKYhPOLHSeGj6I/EhXwip2SnE=;
 b=Mp3L/rOZXyDJoAFQsmJCdtTK8iJF+IjJuMo0sRPEoAAtE9FHD7UmGAML
 chRGR8/tMwBuBbgpLe9VAGmuYyf6/hN7942q1OEaUAhlCDd5sNijEcQoI
 +KFvnLMK1e7+5yWW0pEM9v2hbUTyXf5h+MGWnwIjez69TROJLnIToh2yQ
 hWIdMtY0XOceqWKTda48+yO6lewAPyDLzw4jQ0odpHtYZfcKvr2xI2l2S
 Cpkb/4s6vU5f588lc1ZS/0EiUfJ4+tCwMHu21ssBm6DuRMTfeYs7+NsNy
 ghqPAnYvBIG1ugimU2YaJHtJ0GcXFs7/HwhMbJgKhVByjN0h5DAc087Ml A==;
X-CSE-ConnectionGUID: Dg2h2dehTyyHOLFwFcS+KA==
X-CSE-MsgGUID: Ek10mQdbQxm/QIoNd/DT9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5055118"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5055118"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:06:43 -0800
X-CSE-ConnectionGUID: e5J3zKQATeWNWr4As/wGKA==
X-CSE-MsgGUID: +9bOEQK7Q/SiHBrzSh7HfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13851292"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:06:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:06:42 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:06:42 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:06:41 -0800
Received: from LVUPR11MB9812.namprd11.prod.outlook.com (2603:10b6:408:39c::15)
 by PH0PR11MB4774.namprd11.prod.outlook.com (2603:10b6:510:40::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:06:39 +0000
Received: from LVUPR11MB9812.namprd11.prod.outlook.com
 ([fe80::fea7:8ea:193d:bd2e]) by LVUPR11MB9812.namprd11.prod.outlook.com
 ([fe80::fea7:8ea:193d:bd2e%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 23:06:39 +0000
From: "Ertman, David M" <david.m.ertman@intel.com>
To: lirongqing <lirongqing@baidu.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Daniel Machon
 <daniel.machon@microchip.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>
Subject: RE: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Thread-Topic: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Thread-Index: AQLROjqv1VG2m6W63EhyDfW86NCqYrVi7i5A
Date: Wed, 2 Dec 2026 23:06:39 +0000
Message-ID: <LVUPR11MB981262EEC6AC4CB3E5C470C5DD4C2@LVUPR11MB9812.namprd11.prod.outlook.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
In-Reply-To: <20261201082402.2986-1-lirongqing@baidu.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVUPR11MB9812:EE_|PH0PR11MB4774:EE_
x-ms-office365-filtering-correlation-id: fe717a41-d80e-415b-678c-08df50c8ec3f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: LhXoqFDam2hjD7/0v3DUt3yvAoMPDGVIu1uFWu2QiS9tzg1+ZHfI0MneuAqkW9HmftZgg8sGJebFNUMQs7Df2g/uN293b667W1z3BvfIny3egJjfD4OaA0EdVYdyaK7q7g+0QeFQsPhq2ycNUVk/TDHYrs4Ru0MBAnAxFjTPuhxnO+/99jMDNe1uCH57izLR9l7NkVzYUlCxl3rPFOQ/9s6X9IVBqGtI1kH6dRPrfKwL0E4/zwf70146WRuJSBUL7zSjECBj7me/Ku+0+myMaIPeq9Sy1IU92ZLIwluyQDGp3H7XKivrwNHSsA5xxdqdAX+2XMZxF5JEc37hsxhVsEPbkUyreK3uVVji4uz2TzoEMiQZOwCFg7DnSrLvpw9N7oxhCF7bcO6LgN2XNDTWV/KJ2TDsskdSjviKKOxMc/HJlGrZCoQQdpC2+kKimCOJ0vSNi5t8Mg0RxiCA2jTUUJkpi8UoIUpwROSN+37rQrSmO1vsRTzZX+BHT6cVu7PLfeYlf7wdYGmvhu+mXMEbyUV1hXCk5KurjqCJUfRFv/9FZWVXzv6UFkBeIygGDkpwodwQNxSO3KWogn/TsO2KnKAI8shxdcyU0gwDjXFb+Nh1AS2bv9aKU398Xi8DrE05B9wVm8ILRuczg59HCj0+qBI/E8PjcBSHsyEL6jTo/aiaXzjWyVUV4YgwPL7g6GFGbw2bQ6SX1QxDBAF7bag1z67okrbwywjdxD8oqnFlOEU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVUPR11MB9812.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?LXXwhSDedOk3PWHKYoF3JoubyWYRXO/VX/6qTnzDWX6dVoW7tAYIY9hiyiJu?=
 =?us-ascii?Q?JeSsTqtVPOs4RkcA0PXnhiYZx6pcNwZLHN0fSsrV0MGdnMbxcREPowxCFOCJ?=
 =?us-ascii?Q?wjq+JqiBKx1+BnQ0JprjFPlhRaM2MY7wzYeE77aqtxhTn86uC7Wjd+Y2s4lR?=
 =?us-ascii?Q?fG0nEE7kV4OV/lDxWgFvZMVrbwftXhOg55sx8JAkfNNphVI6q54+Ydso1fLd?=
 =?us-ascii?Q?V/bZU30WWTn//qom7r+NBwLjhy5qDK0/yr2KqrZNT663AhXahEgzXGdHvoSw?=
 =?us-ascii?Q?3nLS/sXZskI8Rk47OBCckSJilPzGeSqk/y3GRQXJK/B3urGQ+D1BDegf/MUG?=
 =?us-ascii?Q?XeoB0ETvcM+VVS4a5+1ESkZwHta5NmqWILcA5+cRp6H8uGfzFbtMlDil/27/?=
 =?us-ascii?Q?MMC4TlfwoQm8WwHcb8XnVjZl6dervzY33WjkqCnw26tUP/dhpv/Q5lyzwZrD?=
 =?us-ascii?Q?VAHn2qDK6ohVSCYhYIkLY5fEiUlWcUflcNi8t0TXAn8HXWKnMN9Qg9xjM0E6?=
 =?us-ascii?Q?LIUZDxEezxnu0yS9u5ODSl353rJ8UfqYJNornND13YxAjexa7poDMmN6MHzs?=
 =?us-ascii?Q?r7wBDZyK4gYrdUjTHww5FjLUAa9SYf9el5ds3wRNPjr1u3Cy9JPg8TPguY/5?=
 =?us-ascii?Q?kIlrvOB6xTRQjDAqchwmO0y40CaqzGZZTNkertiQfmYM0qGaRh4gfU7O4rSZ?=
 =?us-ascii?Q?zZNhSFMtvmO3gQRVoSK6wF+eIEjPFa2o9nIbVkikgSLE3nMpnBAGAt51ppI+?=
 =?us-ascii?Q?BLu7BKwe8LIZwVXtkCo6sqfz6ZcnrSHuvSEypMZNRbT5l3H/dX2c6vOUC/3C?=
 =?us-ascii?Q?8iY4mOjYdUfEnLWMnZWMIgjSnXnGnIegniyUXPhzsaHKEkrzzjSkkGiCK4Be?=
 =?us-ascii?Q?/EH/HF3iv4aF9RH8IzYHe9ieG+Fg1ovBgKgX7WooRJ1jMEb72mL9vlT0zYNj?=
 =?us-ascii?Q?m9zpsHcmMNebDZzPQy6BzCFlFL851halFItpdceQORXywCU52GcoifvzRaJm?=
 =?us-ascii?Q?RFQedeE6FtdJn1974kvbyuyAD1ZJY0tlNLr07aCKuljaB9Nf9eKwmeGfr+mF?=
 =?us-ascii?Q?tA2lHFklppqruG/ij7tsRj986mKaW1USRF2G7DfYKoDlsBSqxdwQ75qr7v4N?=
 =?us-ascii?Q?NRq9LBAFt4NWQD+1e4NDC51vGMCU+GtiOZMIopmTLMdzcVdP744btshPEF9E?=
 =?us-ascii?Q?NOj5kk69bMPsTthHWjoHXrejGJjc4l6yF9LmAlXSWMEcIvK/GIk36mG4ocKu?=
 =?us-ascii?Q?XRFGITIoC9lCIB7bFAecimLUlwFu0Re4LP/DdkZ3p3cw2scm1eEb59+pNvha?=
 =?us-ascii?Q?wQ8pAvcihKquvh/FSDc+fsdOnDPZhldwDPyNkUhAKElpVZRqw7+z1bbNMMlP?=
 =?us-ascii?Q?WaKDVntknWF07lsdg0WTZoZNzdK2F58JB0ehvtezdrrbty+66foCqdt0Arv4?=
 =?us-ascii?Q?HXVpXMQpytP/3uBeU1SOl1cHdCeFp9lt7U6X59AHmCemJ+99iUs4RahVFlhM?=
 =?us-ascii?Q?ET8poFwgtE9Pl7Pa32E73HDSRyxMozHi0DBiuVlbO5WjTLXs7A/51kH7lpJY?=
 =?us-ascii?Q?jJidK0+CrBqEA2XJkeLkfLgsNGa5BVpZ7+iK5VNFZ39IMq5oj/2+rQ8XcPvU?=
 =?us-ascii?Q?ZIv5J1AfcFgZsaHHu3VoWFNzO2Ea9kMdildkxMaj9dbV/X6gSUDMddq3PE6w?=
 =?us-ascii?Q?8v7J+Sejki8RQnfHgVOQKH7BJGyQ9nUVTFR1xq9V7rLmM8FEo002B7gGrF8+?=
 =?us-ascii?Q?t7skgx1xvw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: duHh8g9ShWbRm5nfVEoeTHddG64pe/FaL8rF84Pb9wGDJCHrcgiOoWdr9MOb+SoO2kH17G736MSvxS7a2hrlYwGcxWn0uy9+m0s1zJTAhoZT+1kFhs0J5TAMw6N4oIPpzFVrT3LQkHMcgNO1wMJO5PW2XnCh+VKhhbO9P8Vk6XtAVQ9eaPnc1JoMw01Jdd+FCMl9WTzgYMY1eelhn0Ss2dTokukZOZs2oLbILwtDWnZvWJq7TqUjvLeAaVoA18NrgiP1wWYcJWK+l35MW80VwaWsJo3aV3HLI94yuK343TXurdZvIWZOnzyeXQQDMc3Wb2g/YNsOqnziApGVDCmr2w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVUPR11MB9812.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe717a41-d80e-415b-678c-08df50c8ec3f
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 23:06:39.6104 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5r7H4NFlyeukiFG+xZNNM1p9otfOqdMBzT2XPBHnfyErU6vFRkVHMnjH8DEjqVGHY53v9PksaWUwNrgephBWnWEzS/IQhRMEWR+HVzAixcs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4774
X-OriginatorOrg: intel.com
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> -----Original Message-----
> From: lirongqing <lirongqing@baidu.com>
> Sent: Tuesday, December 1, 2026 12:24 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S . Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; Ertman, David M <david.m.ertman@intel.com>; Daniel
> Machon <daniel.machon@microchip.com>; intel-wired-lan@lists.osuosl.org;
> netdev@vger.kernel.org
> Cc: Li RongQing <lirongqing@baidu.com>
> Subject: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
>=20
> From: Li RongQing <lirongqing@baidu.com>
>=20
> ice_lag_rebuild() only populates ndlist when the local interface is not
> the primary interface of the aggregate, yet it unconditionally passes
> ndlist to ice_lag_destroy_netdev_list() on exit. When rebuilding on a
> primary interface, ndlist.node remains uninitialized, causing the cleanup
> path to traverse garbage stack memory and pass invalid pointers to kfree(=
).
>=20
> Initialize ndlist.node prior to acquiring lag_mutex and checking the
> primary interface status so the cleanup path always operates on a valid
> list head.
>=20
> Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
>  drivers/net/ethernet/intel/ice/ice_lag.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c
> b/drivers/net/ethernet/intel/ice/ice_lag.c
> index 08a17de..18b11ef 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.c
> @@ -2706,6 +2706,8 @@ void ice_lag_rebuild(struct ice_pf *pf)
>         if (!pf->lag || !pf->lag->bonded)
>                 return;
>=20
> +       INIT_LIST_HEAD(&ndlist.node);

I think a better solution to this issue would be to reduce the scope of
ndlist to the else block where it is needed and used exclusively.  It can
be init'd, used, and destroyed within that block.  That way we avoid
unnecessary list init or any "if" clutter.

Thanks,
DaveE

> +
>         mutex_lock(&pf->lag_mutex);
>=20
>         lag =3D pf->lag;
> --
> 2.9.4

