Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D961606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7ptmkKxK;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmaoISla
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0222883A05;
	Thu, 10 Dec 2026 01:30:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d0w2jaxqVFxW; Thu, 10 Dec 2026 01:30:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D6D181154
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796866222;
	b=MQDddaPA6KHc4g4uHiEM1SHvwSer5jk/YdfFs+EG9xJHHdQN9iJnpzT7l4vB1vd9YqxZ
	 +farGq/DRITTXtZ9s3qeDeVVGp1jNbwEm8eBi36Kl0UkodmfmEeVDDbOq/QvrrHcdq7Yb
	 r+/cj6vxHBLT1+NiCbbpYm9TiPvVPmiPCWhkCxCMdJ90YJWLZB+3cMn0AGStpZr3g8lc8
	 c/nS05NKq/WTrtRH2uy6Phn8kodjNGiH0u/TfSMIQvRFwLrbwa+ZGIuHkQLuceCO2uEv8
	 QyGCB70DTcbCAPARXGiYq43C8Nd3zQxsTnzz3OIqMtzbavCW+Gl3SMhfwiOgv2+vgcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796866222;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	bh=N2FSDp2Z/+Q0UrUxzJ+edBKQzNgA1zbgMlRsfQyei3o=;
	b=ItNQ7h2RjpWTqT+aNzrYyfmNr6xaLwOlIIrdWjYsun6NQ+Xs/vvUilofbiRnGhc+tTtT
	 /REQU6DjI6y6lNgGyqnw4TPMgf70hGCm2PlY64UvaMSK6OAA98VfLjRgBgYpTRt5Ue7Fo
	 FbRKkBSopgHGUyZAjlA3ad7golflsRuzJ50tulB31IqUtdUZUTQeGECJ5/PB3RQ6ft/mf
	 pqoI42AiA4TmaA/AZQCofnWE0fbVUPfqhdXWH7FUJy3YAYYMUp8Umqc0oJGlHHBMk0dA1
	 iMZHe0mQfZ88Cc+ZgfCWKtj7/EyIU6FngW4dzjV+onI2RVQ3+ROYSz/E0Zsg0gwbf9A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmaoISla;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796866222;
	bh=N2FSDp2Z/+Q0UrUxzJ+edBKQzNgA1zbgMlRsfQyei3o=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7ptmkKxKugneRJn2GpHW8QaxvfcFnsC2IPQhb2ViiQthtJ2rIWu8ukyI4hdTgLKM3
	 mh8HHVfDWMSBRzvplr4FyzOUUIO/O4NiipQf6PCsXus6a+jmsihEHWQdVn//KzZdlw
	 G2xXXxvirKE7vL0L2ODCWAkp2OInq5250PyNMCiRKwdqJmVt+qbX/x4/5Zb/M6HhE+
	 4OBuztH4vJ7BpyAOXA3OX+oED7XLySHsGB7IlS5ztk99fVqlwpZJ182iDfjWG3nxlV
	 RzKCKUcOqpisLT3AdsWr5v4RQ0wVE6aOeUI8is2TMmWfKpp9SyC1hnBBHm2NxLLOz2
	 Sp+rU5tvUo3Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D6D181154;
	Thu, 10 Dec 2026 01:30:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F21DC25E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:30:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D7EAD80C3B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:30:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkDgaN5xN3QO for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:30:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0879081154
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.10;
 helo=mgamail.intel.com; envelope-from=samuel.salin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=fmaoISla
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0879081154
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796866220; x=1828402220;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=N2FSDp2Z/+Q0UrUxzJ+edBKQzNgA1zbgMlRsfQyei3o=;
 b=fmaoISlaTkyKANvNJad4e5SpYRhVRA5nWanjXzaLipnS55Va6bDsMLvb
 E3SrKvhlzAYVxjnJnb0TBcw61+buEa9lFf1Xms9ps+CzOTAQO0U6DP8jO
 27byE9/VQ+L56f+y5zlgT6S/NqGzkEwFLApD5eYQAGzuRy6L5EoB64Stw
 HzYsEqBEQz1a7LTuSApksedEjA9UL5DpsGCXkQ2zWtreYd+praZ8eqEDF
 As4PcGMhGvDqaCuk4+9qQydIgw6Gv01TfdnWqLqBVj2UHBrx0znuAUNIs
 Bv/GnYy8iIEt5fZX+WhqoGcijp7u5+edhL4FkO3SyadtdD+B7a525MpWM A==;
X-CSE-ConnectionGUID: 05oh0rI2Rmu1+jeaaV3YvA==
X-CSE-MsgGUID: 4crsQUi4Q6m+xdNuCpg25w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5750989"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5750989"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:30:13 -0800
X-CSE-ConnectionGUID: JrACgDQSRiilcXpHyxabYA==
X-CSE-MsgGUID: ++Z9ud0JT5WswxXxdYkrVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15486024"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:30:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:30:12 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:30:12 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:30:12 -0800
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 (2603:10b6:208:626::16) by DS0PR11MB7411.namprd11.prod.outlook.com
 (2603:10b6:8:150::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:29:57 +0000
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd]) by IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 01:29:57 +0000
From: "Salin, Samuel" <samuel.salin@intel.com>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, "Tantilov, Emil S"
 <emil.s.tantilov@intel.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
CC: "Burra, Phani R" <phani.r.burra@intel.com>, "Zaremba, Larysa"
 <larysa.zaremba@intel.com>, "Hay, Joshua A" <joshua.a.hay@intel.com>,
 "horms@kernel.org" <horms@kernel.org>, "brianvv@google.com"
 <brianvv@google.com>, "decot@google.com" <decot@google.com>
Subject: RE: [PATCH iwl-net v3 2/2] idpf: skip empty netdev slots when
 detaching for a reset
Thread-Topic: [PATCH iwl-net v3 2/2] idpf: skip empty netdev slots when
 detaching for a reset
Thread-Index: AQHda/E3Nfh2KZ1gSk+LmwXWzwY+DLcePZkAgDdzHEA=
Date: Thu, 10 Dec 2026 01:29:51 +0000
Message-ID: <IA3PR11MB824491D964C9DCC93BAD184D999B542@IA3PR11MB824491.namprd11.prod.outlook.com>
References: <20261103235354.1063721-1-emil.s.tantilov@intel.com>
 <20261103235354.1063721-3-emil.s.tantilov@intel.com>
 <CH3PR11MB5668952D2735E1955BC05D0F68E5682@CH3PR11MB566895.namprd11.prod.outlook.com>
In-Reply-To: <CH3PR11MB5668952D2735E1955BC05D0F68E5682@CH3PR11MB566895.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB824491:EE_|DS0PR11MB7411:EE_
x-ms-office365-filtering-correlation-id: d3aab604-d72f-4d94-7d55-08df565d19cc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: qeDEgFU3EhJzXW+zHKx6Ga8l77e8LDjMV4rYqk4+CW7p7RNFhF9rS8VpSfz7Kp1/d5+AIAQTU21f/PeWXu1qR6OTY5DeaktdRtm7k9rDiW3cUmt08X2rmjabjfuxzTASvrJe6Jn8apGylCuBYkk9NKija9Gciab4gKgeVUEwjEpDXATE1TOTliQzsG1DPLV28Vr0UGgka5lpAaFeROcN3OYAp4AnrIe3ygNRWNvbDW1Er/BxQytIcZhed9fyTKdwZePsy9WaqghFgMW/39+2L9dJjiRvYS2ZGJ26HAZYXWLnmlHgifYdlZ7vNpmK6M50NHTzll7ayV678gnKPXhZYhifs3lfXE2Do6DZ/69ZZtqXFukfZEkvucdhpBN1n8LYtKOLNPu09PwQwSxi93q69G36M9COj61XT5V/C09/5UKrbdKXHvDCF3u4hhCf2JGGEyyotZaEhy+E1knbnGvJUnwn/OgVlt2AwGC8umBtDIzPyBgGXDleDwumlaoqYHkzih7l6doNaQO82qPMqo0UDWdwZJB4uBe6wk5scZkUY8JRXooR5p0my4yrJ/6eU6h0TcdJ7wB90dOtnBCRhn0Oe2yA8k6FsTXozDFS4S/vH655So3h7VY2cQDMSj/RhvJ+uMN0Y1f1m50P7tV864EmmdHh/EDkJN1tJ1d7XqPwri4kp9UjhQpkKqixSCAfrBC5Ppgjc2A/3DkjCg/481T3w8ZZJwhMf4E9PVd74MZJdTA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB824491.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DfCJerxVKISApa3fbi5wsLdABaT0pVjHJCvIva5dHEIi3RWotgh1nXuANuLY?=
 =?us-ascii?Q?VSulpVmOo3c1pMbvKy51SYmSIUxfyxBJM9uAfz8VRsPzKlXaaWicd86R4p1g?=
 =?us-ascii?Q?hTs3FtlRY0/v9NLLewn8tFD+Ff3JcGvig2SIj0ZxYItjIUrO7Nk3iXV2u6kZ?=
 =?us-ascii?Q?e6y2A/LvGd5rrCAgyqCKBSgZWuu1Rkve7lnF3cbLIhvQUhx1dZ1TZRYyYybS?=
 =?us-ascii?Q?bSG8Sda5IbQaA8QfqDPnkuwNEkjb2035i3u469Rgczp1FQpQFEkmv1tJZOxN?=
 =?us-ascii?Q?Hdp6iOOvZG/K55PovLn41bj/YkVACZu/Obr+1uVfINsZMqyevu39r0yVgVEw?=
 =?us-ascii?Q?qGHR0KmmSbqebk1YSNaqRoniUcX75euVlryog6Q0gEq0O/I0IqiG/vcS6zvs?=
 =?us-ascii?Q?p8lLfUgpQ+ugdE3vw1E+GXuxCkepCvgZmmO9TrZoWoqTAJFNTHo4ErNY4j8K?=
 =?us-ascii?Q?r0N358qDDzGbPOodT8tlUIGT3GhYNde95jELSADrNqKs9QvuNO+tGFE0c0yW?=
 =?us-ascii?Q?2aqZzMVcuweSbiCdCiX0dIBKJyUb5mWzYCzaGO5rrSDtYvapfKxe7Ypw8xpi?=
 =?us-ascii?Q?OE2MuhRTIsw23Ah+dokGXl92A1n/yeVGyECtJt/HQDk3ZzYQywGBkDf4bNeW?=
 =?us-ascii?Q?+NozkmdWcxjKMyvTrnseBBWz/xcrlgi/W/Pc132aSCg7LF6DlY5Ec3c+jpnv?=
 =?us-ascii?Q?5pIG9JEr5OV2mtYPZJmLRKA+7wUQuw0f2vXFS4tEaUkjSaHm6PHWPjs7p1aF?=
 =?us-ascii?Q?i/ZqjwgGelIDe9R8r9GSqzeFl7nINsmvLAO3TBa2EWzXlo1HTolj7RKs7F0Y?=
 =?us-ascii?Q?23kaEm5qtbMTKIPcq9NctlAa9Uu4poVCErRIE0cMxHnOtnI+mqZcFFGfMfSX?=
 =?us-ascii?Q?Po+eJgRPBn1RYqyXaKpa8uA1SBYJpQ7+vV7NHkq95yRdofSov0aNeT9D1sJB?=
 =?us-ascii?Q?YZWMp1RCq2+7n6R5Yjrc9oteVSdwzLrVr6kZjcm237NW0U8BBOtfDadIYKh0?=
 =?us-ascii?Q?Wp8J3pqIfxLUI9302RXQt9gQ7lheO6TNrSFJcrrCEiC2Qt3J8aVWtJfJtGZH?=
 =?us-ascii?Q?q3MpOQgHKPDxgm5P/xfqFaVQ/H4Ne2A2wNuet6CK7tGfZBsXerS0LFa4qdLe?=
 =?us-ascii?Q?9AkqhIt7Gnrh5Q44eQPKnBdi4ZgfYDAXmYXz3NFesoBcGntLZvg7cpMvmcfC?=
 =?us-ascii?Q?py1JM2bJjM7BoE/bZVGcVlPzY7F2R2z3ZP0Te1lf6UMrovitl+TZQ9ntSK0C?=
 =?us-ascii?Q?qaJDfuxCzinMM9sbb33rYXMabacG5o+aDtRifWL21a2dApLaaNEb7vkwKT9g?=
 =?us-ascii?Q?+BCyri+yw6zLJbmUoVIs3vG2N9nli//O1pICyowZxPrn4wg64c1PmKuK/Nty?=
 =?us-ascii?Q?uQPTKC9/PTUFeWUQwLtxo1qUmXV966Sh0wrF9E9xQVH8jOh1KTpywz9lby0P?=
 =?us-ascii?Q?UDlbvUmUU9jMfnDqAaUXUjuz5L3o6S76FvX+JkZFYPBk4mVk3ezG0rGs2j3R?=
 =?us-ascii?Q?EH3bHptmUNEetU/oMbQzj402dJNG4yY8/EuKHwS+095jJQPwQ9MJFH0LPKRU?=
 =?us-ascii?Q?/ziQBpXn5EkySFp2wfzgNGXvhF10vfPESnKWPVKUpPPReaCH02YfoGcFT8ZE?=
 =?us-ascii?Q?5qHR58Cha8z8NWoaetkKn2ScNYl8CdRIQHboIIy5GgchPmh57J5S1pWAgPD3?=
 =?us-ascii?Q?B/OSnkPX0QtOB+ETbUHU1bJE3k2UZKEg+0KadliBqc1Hf3+V?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Nwk2gNnOl0Er4l9nMgOxE7iIZixbP48ZZWFbT9mpUeppJG0LvqZU+fG3DWToBl76N3qTKeePOpvqA+Xc81FIp78GO/d5j5QgcaJzB2LG13hN3ctSurGoAgA71M9acOpD6WaaP71naOXH4XACDlgsd/xY5xQh0HgLI6hVuAoWLD7x1X6HgEpwYHyXOyMxKwfIovWzjuokI6aAF3R11Nnxm5wyTgZ7xtRD6GGLI5nMi4sE4/m5wPpBfTbdAPnPey0BcSCoWBw0s9SfoQ7qmbjdpkGAjiuRwgT+Pxo35Tmd7sTRLc9Wbb4FwGqjQiyvud6ZJGrQlcGwSTxgempAkqsioQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB824491.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3aab604-d72f-4d94-7d55-08df565d19cc
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:29:51.1529 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rEidDXquUHeKOpIi7Z9glawYB92y4RW4tJTqK8zJfcqW9d5u4/EDtpiXRNvgHWkh4b73lMSpDJyOXZOpYUXM3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7411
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Loktionov, Aleksandr <aleksandr.loktionov@intel.com>
> Sent: Wednesday, November 4, 2026 10:32 AM
> To: Tantilov, Emil S <emil.s.tantilov@intel.com>; intel-wired-
> lan@lists.osuosl.org
> Cc: Burra, Phani R <phani.r.burra@intel.com>; Zaremba, Larysa
> <larysa.zaremba@intel.com>; Hay, Joshua A <joshua.a.hay@intel.com>;
> horms@kernel.org; brianvv@google.com; decot@google.com
> Subject: RE: [PATCH iwl-net v3 2/2] idpf: skip empty netdev slots when
> detaching for a reset
>=20
>=20
>=20
> > -----Original Message-----
> > From: Emil Tantilov <emil.s.tantilov@intel.com>
> > Sent: Wednesday, November 4, 2026 12:54 AM
> > To: intel-wired-lan@lists.osuosl.org
> > Cc: Burra, Phani R <phani.r.burra@intel.com>; Zaremba, Larysa
> > <larysa.zaremba@intel.com>; Hay, Joshua A <joshua.a.hay@intel.com>;
> > horms@kernel.org; brianvv@google.com; decot@google.com
> > Subject: [PATCH iwl-net v3 2/2] idpf: skip empty netdev slots when
> > detaching for a reset
> >
> > adapter->netdevs is sized by caps.max_vports in idpf_vc_core_init(), bu=
t
> > idpf_init_task() only creates netdevs for caps.default_num_vports. Thes=
e
> > are separate virtchnl2 fields, so on a device that reports max_vports
> > larger than default_num_vports the tail of the array stays NULL, causin=
g
> > a crash on reset:
> > echo 1 > /sys/class/net/<inf>/device/reset
> >
> >   BUG: KASAN: null-ptr-deref in idpf_vc_event_task+0x22a/0xa30 [idpf]
> >   ...
> >   Workqueue: idpf-0000:83:00.0-vc_event idpf_vc_event_task [idpf]
> >   Call Trace:
> >   dump_stack_lvl+0x77/0xb0
> >   kasan_report+0xca/0x100
> >   kasan_check_range+0x100/0x1b0
> >   idpf_vc_event_task+0x22a/0xa30 [idpf]
> >   process_one_work+0x917/0x1940
> >   worker_thread+0x5a5/0xfe0
> >
> > Add netdev NULL pointer check for every vport in the loop, same as the
> > max_vport loops in idpf_remove() and idpf_init_task().
> >
> > Fixes: 2e281e1155fc ("idpf: detach and close netdevs while handling a
> > reset")
> > Signed-off-by: Emil Tantilov <emil.s.tantilov@intel.com>
> > ---
> >  drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > index 791ebff98507..0cdbd81b1371 100644
> > --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> > @@ -765,6 +765,9 @@ static void idpf_detach_and_close(struct
> > idpf_adapter *adapter)
> >  	for (int i =3D 0; i < max_vports; i++) {
> >  		struct net_device *netdev =3D adapter->netdevs[i];
> >
> > +		if (!netdev)
> > +			continue;
> > +
> >  		/* If the interface is in detached state, that means the
> >  		 * previous reset was not handled successfully for this
> >  		 * vport.
> > --
> > 2.37.3
>=20
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

Tested-by: Samuel Salin <Samuel.salin@intel.com>

