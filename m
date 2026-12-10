Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9134606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=RfP0DwGl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gG8aQUuj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C72C983D53;
	Thu, 10 Dec 2026 01:44:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3e69FmTa_O9; Thu, 10 Dec 2026 01:44:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3397283D48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796867092;
	b=keMWG4TRPclCJrF36fm5HSj1/RCOR2nlmKoZxrl/ebg/S3/WA77ON1FIKs/Ocw43oMCT
	 TXtGLuhUof1tXg/9W9+oJUvxGFchHRc+cFwE9zjKV/IbWIdaFqL5cp8Y5gldUu54hk9Yi
	 9erLVuURKi/FnSJwxLkFF0jw014Odfy2WMXeHl9HL5ElzAfWiW8pasdi8UVCq5LG1TACR
	 xCx+rL3qHAz76xs0r9zMdkyWApLOd1GtINAaj4FXxBnhERItnN/mXHH3PZsbYrXLMCoGh
	 jLsyKXcskJH7UbJOiftbLpgc4SNXQDarYluBzQvjY+xBoqz1V9Kdd2hNA+igBQA+cjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796867092;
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
	bh=mXaBO12r6KKEzcZtnudFN6knTZ+Pkh9BVkjNb+LvuoA=;
	b=UuUjVTyvWjLviXqvFlJg44mi0PMN6g2O14+cY6mTj7KS+sDY8x3gt4d2tmPydhSV05Mw
	 /ADendztDRTseW8HpcxeCjqJdybg2kZERYPKiW9nImpZ54GYrhH/oZgJGFer1QxeN6ZHo
	 UEYeQoRp5qAHRAyt0LYPf5h/dbJb4v4cB4imu2KwonicgTw7T6XDvGxozOj0hWY7Yi+gV
	 +b1UtMzncwY4DOAfsqCDoncSg84uG7PwmrTf2D9TPgDDxA5cVhSXzwcBY6vECHWSN2KC7
	 cHp7XkXpqRYWSryYWJZaeNFDlfoBonaD5rjnq84CdcRXMlqvNDCdtRaOCQoIhcn95zA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gG8aQUuj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796867092;
	bh=mXaBO12r6KKEzcZtnudFN6knTZ+Pkh9BVkjNb+LvuoA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RfP0DwGlKZkpmHKb1F0fbSh34PWzdgrcCmhee4HDgfA1QBfAx8nDSLA6+jo3qyny9
	 JprC4qe436XBIJh9J0l8m1l8A2zkvbWrhdp8gA795DbEZQK7BSgWoUR3ah8W61ZQZH
	 tFERTjWBWGe+CBHl+T+kqWe3jeCDyw2V1DEGJmexWPI2ZYA+0DzC8C7XjVMCHj0N6Y
	 S0bAQ+hdG7NHUK29p31L2dsK4ddYc6PVCX2k8Hp9sVZWbwROEqbrt0maNNQ2dGXXGH
	 ZHJ0cloalwcKdIktuMulj/WpWuwI2FZXsbw4iQeUapcLUACSGDt4woKBASITitEx/q
	 xd6PGxU2QX9Ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3397283D48;
	Thu, 10 Dec 2026 01:44:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E75FB25E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:44:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D810B83D47
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:44:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yAh27n0rkm4Y for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:44:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC1C283D43
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=samuel.salin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=gG8aQUuj
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC1C283D43
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796867090; x=1828403090;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mXaBO12r6KKEzcZtnudFN6knTZ+Pkh9BVkjNb+LvuoA=;
 b=gG8aQUuj4REVyjtW2C1idjWZbz5cJnHyu1PjvRaKk3LduZpnFEQrcPD1
 0wuxSh0cRaFurr9P5l7O3+Qh6BVzi/LSEeWnxsJMOxtXJmG0jwaUNAxqP
 fWCPXUT3t+gZ92TYF9YpMAchDo+Jm/vJQBdvN9P2YkHZ93qD9SmUyJw1A
 5voQieexuUqku+q6lBinpPJ9BodozV/eazU7tLRD0l6ZD7JO7n9Sw2ZP7
 EECLDFhfUFoG1K9aGOSNFHXaVzpjtmEg25E3qgOjWJynrZyWTjTpiWbBp
 RQBQdF0hfeEc98qncoeMo2FPAa8SWTiIWw++Oms6U8R6cx9X8b0ws46TC Q==;
X-CSE-ConnectionGUID: U4Wp2ChdTdyzw0/hAz5j3A==
X-CSE-MsgGUID: P5067ls5R9C8IQe9baWDnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5837289"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5837289"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:44:49 -0800
X-CSE-ConnectionGUID: nVLdMrp3RNSaxMODhq8GQg==
X-CSE-MsgGUID: hBHg+ge3RpOC/JSy/tMNLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17407510"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 17:44:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:44:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 17:44:48 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.68) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 17:44:47 -0800
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 (2603:10b6:208:626::16) by DS0PR11MB7411.namprd11.prod.outlook.com
 (2603:10b6:8:150::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 01:44:44 +0000
Received: from IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd]) by IA3PR11MB824491.namprd11.prod.outlook.com
 ([fe80::c2b7:5964:96e1:8ffd%7]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 01:44:44 +0000
From: "Salin, Samuel" <samuel.salin@intel.com>
To: "Korba, Przemyslaw" <przemyslaw.korba@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
 <arkadiusz.kubalewski@intel.com>, "Ilichev, Konstantin"
 <konstantin.ilichev@intel.com>, "Joshi, Sreedevi" <sreedevi.joshi@intel.com>, 
 "namangulati@google.com" <namangulati@google.com>, "Korba, Przemyslaw"
 <przemyslaw.korba@intel.com>
Subject: RE: [PATCH iwl-next v3 1/2] idpf: add direct access to discipline the
 main timer
Thread-Topic: [PATCH iwl-next v3 1/2] idpf: add direct access to discipline
 the main timer
Thread-Index: AQHdcqPejo5MhHbZ+kCmQF+jKQ/zordVqm6Q
Date: Thu, 10 Dec 2026 01:44:44 +0000
Message-ID: <IA3PR11MB8244919AF21585C333E4AF618C9B542@IA3PR11MB824491.namprd11.prod.outlook.com>
References: <20261112123503.234508-1-przemyslaw.korba@intel.com>
 <20261112123503.234508-3-przemyslaw.korba@intel.com>
In-Reply-To: <20261112123503.234508-3-przemyslaw.korba@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB824491:EE_|DS0PR11MB7411:EE_
x-ms-office365-filtering-correlation-id: 61bf28de-7fe9-46a9-db47-08df565f2a55
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: bC91DmX6SngVPr+U73k/yIVofsEFngoE/qFY7TmdOyhoN+WqYWrT1AnOyhOtgQ9U/tdaOSQ1Lz5LupN14/tKeIv0bcdwmbwZG+SBfGlW/3lJPkoVac9uBu59LJEvQus4kKswPI6pSr5geFsciW9W30Lt3nW4X0tAdpTt/UMwepPlDnfA36SXT/pEQMeHGnYZo9cyJqR8MG1gF9mxFPJyUEOzoIPhls9Cq+k3EftwYAMGZBO8DkY4NpKRlizaDuhcihb5pZnGDXc16bDXo+JABKpSY9faQrZJRYwAUiLY4ldmTpLWbyUmhBNS8cjiUQI2sEEDbdgxd6zA87PXCsJQijM8FRGbn7pszN9pTD7kMxBabhjx3KzkdWt1m7zWhl+2f5U2414aWRGJyEkmmV+Wr4NppYL5ExYG389sw1i2chHy4ZXkwzll8HFMK2tI5CGRXIu1mvBKpoEuKJWe95l78Vv20j3X7aeS1sufpWlpnU817o0W7m9xQqCXPqQFh2otvq5Dl1KzxQRJvBqimFK8Nm374u1hBJHBre99IklV2RlZ1DdNcpL+u8gGYHWGem86f1M/4oCuqmGk19GEG4z+Z9e+bi1xx4uomFtiB5S+Vi1wKHQhJ5KBHXH7A+VwC99Gij+NrSy47vbvlEAVhknaUNbgEcuuVO5WywmgyNqat9rulNfNHMupd8wpXjxvyPBLVZewG6dFwANAEmALb5XWYH/9xztKY8mYCdOYbUb4qi8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB824491.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?VDfzkhH3Z7m85zODz99W8x1ZhXa5KCWlDHUUE1mjOrhXCtddnIcV3WTjyO9q?=
 =?us-ascii?Q?h3MeZg7doeiNIcnRer8aJU7kPCX8+I3QTE83jY3tG9cPUvx5Ums3VJyrbwC/?=
 =?us-ascii?Q?skXXwTTlEZu5Z+FQ48QnRGRAAE+DWXWsqW0F85puNxWnghG2X3XMuOzfdag7?=
 =?us-ascii?Q?2fXuZh5mpsLYGn5kD0NKEb8YsMeNK/eFQvmhXZjza8yBn0OA11F8+1VQk2Pq?=
 =?us-ascii?Q?geUgImorhLUUtJRx5D1+fSoLKZJbcTz7SLM6jVHbeRaQbQOlx9cxNtT4n6Ot?=
 =?us-ascii?Q?stpp/oMCh+Lwd8f7NEIKGgRw5D5TMGUh1dAbz4FSiqi2H7KEndbDR/5BBhUd?=
 =?us-ascii?Q?yLSjN6CkRV5ImPQZBX9OUoYx3RLf6sUs/HGmIxjkmSzTY27Lr0jIun3P0z1n?=
 =?us-ascii?Q?4s8hvmo0i9a7q7/8G9BVIrhnYCxP3NoDA5OGE8Tgzp5IhR0OkTjWJpHT00iC?=
 =?us-ascii?Q?YEMAO5tmdBOfJSVnVz+ouJEHgPgXGsvZSqKHq7V5kHtjZQ7hrTsEtl2VhSdX?=
 =?us-ascii?Q?ryPIT3DMZlvSn32+lY8m54dzLP3ByHnS0lfXkj/s0LuEE866JKlCnsuSBBiZ?=
 =?us-ascii?Q?0+oW6rzyLnFpDcw10cokoIyuPHEJE/9MWIaugVZ0iF8Og8j0RgYLNHWRyjAD?=
 =?us-ascii?Q?CgjybfOUAFYoKa4GcBhSuyZLKj1Yrv2nnu4NScak8pH+PbpDJIkselfX6kq/?=
 =?us-ascii?Q?x/g9PsLCsI93Ao1Qq14m5Hyei5r77toOE12gOy/1Zfc/IrVJM4WQNLapP4xa?=
 =?us-ascii?Q?Fh8mQopbHXSEwCdyCPbU4+bGPz4fhFavf3+c7Czg7Pzwuqx4BKnrNWaEmK+c?=
 =?us-ascii?Q?LsgQ7N8yp4VjFbz+CodvhV1vOCWWdBfR64c8vOivTfpU79VrrGEfjOnfM2K2?=
 =?us-ascii?Q?LXTOsMJGY0CBDxwrkqbgy1u9t65tUaS4R8sxolevPZAs5UccXVBYQZbbAqjI?=
 =?us-ascii?Q?I7j5WHnGLnf0lvlBNPWXf2CbZVOC67TsX0dehISdiNse+PW/gWZv2x4PGQhx?=
 =?us-ascii?Q?E40HG0SSGqxkTo0QU2wrjd7Z5P1FjpM3Fbg12BvzV5bToYnQN1ukzs3lt0gs?=
 =?us-ascii?Q?/+/uUxiE3tnyUi4n7djL6PFKPUj8/Vkzjl+76q8OpNy3Zcw0YuBnrvukgev1?=
 =?us-ascii?Q?ecJ++tXgM3ap42Nv17Wt1tYf1GpkMq62EcNN+3K/lgMIibL3jt+Kf4il5gQO?=
 =?us-ascii?Q?8hY1NuLAcLavL9VMyMywWAom12h9a+02Ut5L3FWHei3hw2MWSrZmLlynDYMI?=
 =?us-ascii?Q?LgD1tf/nPJxJOjC9RoaLszxLLZeoFD2gLK6c+dCzYjt7hxXhSU86DZaUItWW?=
 =?us-ascii?Q?11GOK1NoKvn52zS3/eVy0r8MFVGr2EYEE7qmY6/dOd/H9d+3UXTgJcu42Cpw?=
 =?us-ascii?Q?t7FWJZ0o7tjEdOPAJdYQRzM4tUL71f2onMRt7UrpwORaPytsV7RO2efCWdm9?=
 =?us-ascii?Q?kgduBmKZhVJEHHgb2DkFu6C5I/p30hXE06q/tevB0QA/xS2pHTAd0FfH7xQC?=
 =?us-ascii?Q?bdHSB4i7iYDHflLsKu38KW2eVcOJY20zc90M6UaFz9Hkq/hnGZr+s7ecN63Z?=
 =?us-ascii?Q?6jE1PpzZED2gSaQmrZ6fTjSq3dWlk9XOYcSkMr4LDYY1kC0KXk6c+aCZwSTd?=
 =?us-ascii?Q?bGVtQIlpEeQ/ypI/IBAJnaaeUgexEsW/5BWQ0HODuk+uTwEhW3sYJBDBLOZb?=
 =?us-ascii?Q?0jYRkv3O9X9zfKe557rDLIgjXBY28aHSokD96XkQ0+LXcLof?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OXbMtExv0DV/Fb0WpX9SWtNnYu+Cmq5yiBuQLCe2iG/emzEBIvWkQgZ4/NTGvkhKY23bjDqXnY/VAVtiSIFvNnScrSPVh7Q+I4dwF1v2vWE/gGOaRMxpCxeRC62ggw4zbQrPtrXs4G7OXdgzOA+tP4UxnwiawFo98LTKTr2jZ+FG6V/ea0zAXVuyecBTF4QH5eU0UtT150ATkCG7qgiZokfk3pot9fXaOnP4wh3ubFDLRf78vWVOruMfZdZ2OA6fT+Pf6ux24yGjjPxtYS3YK1JEh33nTqwy59Im0Nk4FT3Oy41pykA0MR1Lp51DOUct+M8T5lNHBznfBuFuHYSveg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB824491.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61bf28de-7fe9-46a9-db47-08df565f2a55
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:44:44.1869 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nQ7sg5FyTQJNYADqRjzByUHyAu8vQA2ulc8yFmC2gfVevtWfduKsuNIRICbifMu6gZLC/VnnrSC+1nmJSlY9XA==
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Przemyslaw Korba <przemyslaw.korba@intel.com>
> Sent: Thursday, November 12, 2026 4:35 AM
> To: intel-wired-lan@lists.osuosl.org
> Cc: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Loktionov, Aleksandr
> <aleksandr.loktionov@intel.com>; Kubalewski, Arkadiusz
> <arkadiusz.kubalewski@intel.com>; Ilichev, Konstantin
> <konstantin.ilichev@intel.com>; Joshi, Sreedevi <sreedevi.joshi@intel.com=
>;
> namangulati@google.com; Korba, Przemyslaw
> <przemyslaw.korba@intel.com>
> Subject: [PATCH iwl-next v3 1/2] idpf: add direct access to discipline th=
e main
> timer
>=20
> IDPF allows to access the clock through virtchnl messages, or directly, t=
hrough
> PCI BAR registers. Registers offsets are negotiated with the Control Plan=
e
> during driver initialization process.
> Add support for direct operations to modify the clock.
>=20
> Co-developed-by: Sreedevi Joshi <sreedevi.joshi@intel.com>
> Signed-off-by: Sreedevi Joshi <sreedevi.joshi@intel.com>
> Reviewed-by: Naman Gulati <namangulati@google.com>
> Signed-off-by: Przemyslaw Korba <przemyslaw.korba@intel.com>
> ---
> --
> 2.47.3

Tested-by: Samuel Salin <Samuel.salin@intel.com>

