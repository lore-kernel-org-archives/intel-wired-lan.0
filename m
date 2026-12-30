Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3F2606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 11:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hx+T8ELy;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RqnOSMjm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95C9F606BF;
	Wed, 30 Dec 2026 11:22:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gYcgArBezAIr; Wed, 30 Dec 2026 11:22:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C8AA4605C9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798629768;
	b=UFQSnW5VTN2XJv9I6YpeCi39pXd02p0Ew8vKAE866/RRm9+QsM6vd4LY3sVxjiVgxjSz
	 bHbW2+4SIsB2dXc2dKGOB+KjYvTxk6bL6EFUQN/bjTu8BroeH1hEl5/LDa7x/P5lXBh4K
	 4kpt5Bt47bzFvrLaQnncnBYmBtFvboHejfprk84em9PlbbNlZDHJHWPO7d/ELIDwh/Tom
	 fSMjNVsUz/GhTGfmS9CxRWHqLRp/yyOoNfDhZPTVnPIwva4YzhS00ZLxNRo4N39QCkda+
	 /7Z0I9aWo8z/Rcj0395EB6IQzF5NBbzlkhLo1jodLRi1nGMZWxU2+9jIqneBgxreA+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629768;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z/5kMEENoDcCgc7i6hNNsLwsYHBawWjsOcpzPgshZgc=;
	b=rEAzgN/+hZq1Cnwb/TAcMEnBtkzOWVj39EIdFBeHFkfUcNCSPrdZuwiZlurZjqLosFFD
	 dayV7rTTc+T5IlfhGY/QcLsBCKceKnBb6xHE7owY/H7AowWOSKjVTmwzEgzes44gdt5R8
	 TXcU6FSe0wkA4kEahqw3+65e0tDWc7PSfASGfaiMbSIfB6gj3ajjmzGic4aKD5vvSklmF
	 mc3HIY4b971ryvhMYAMvpQqkHEQPvmk+HghrqQbD9UY2muMg/1NXW50M9Fw7xkuA2y6hy
	 BWe/tkLxk11Kn10AHWOUdEx0NNlwzsNNvSvY+Exnc2qFpG68aSaVP0BexanaSsc/QEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798629768;
	bh=z/5kMEENoDcCgc7i6hNNsLwsYHBawWjsOcpzPgshZgc=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hx+T8ELy0z57CC/9vqxyrKWugHzzpOKriu+UoZ0KP5rmVru6Dj5yA8a+5KuzwpcRs
	 h//7dyAdWkOUmJnZi9GZWNY6lbJASCNljU/OMpsOGSsFCjVfwFp9kf3EYg8CQQs3xB
	 lF55NXxGLDA6aNTIO5wbPasMwV7h6cx8Bt4UywvEqvqFp8pjhLHdbaq+Bno007duEV
	 bSNwt+sMd0ScgWwRg90vYcKEWZzUQp3itbWtCtR3P4xjskc1zSKCpqT9Yz5L3lnkUu
	 8zxRXqip7ff7M8xYkchBT+IwmPnrjzaMYJhE3d7RqenGeN16/T3XPFbXIjbXhGvUg1
	 c/mCNYMc8jeMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C8AA4605C9;
	Wed, 30 Dec 2026 11:22:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BF037D3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:22:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B0DC940540
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:22:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7b_w1pQIqKm for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 11:22:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D269F4053D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.5
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 30 Dec 2026 11:22:46 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=RqnOSMjm
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.5;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D269F4053D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 11:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798629767; x=1830165767;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=G5RFWOCcLFItexfabXAS+9hWY2ajS7/egXFXvbNk7xU=;
 b=RqnOSMjmVIfg6uI0ZCSKqg5n0Rg/oLbRZr1aaNxUNDzqdGudOZaBR62C
 z50KRFRF3eAiy8yB0Po9ToXQEUnAe5Ohp9V5Lvuka0k1M1CAmu0ePUrpM
 I/5YnLSCaJmA5fCgUSawe7Pf6peO7aQ5+gyorH03kIN0dYlO+4XsjvPSE
 kif3G4lTSJfza6qAwesXnTEqKrlDv3iGWFbaxIez866GQihICNd8U0CrY
 /c4uMfMuYh3qooZlRcJ8R2svTiV5rRcG8DlCQwYbAjFML7Axz2DTHx/xM
 ctxsq3LNgHOkSYhhS1N8z9trhPMWZj0Vr5rSU+0v72F3fw9TYeZkWl/qJ w==;
X-CSE-ConnectionGUID: KtwK3SGrQOmdweUSkMB+2A==
X-CSE-MsgGUID: N23lPb72TtiD883Mf0+6nQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1202571"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="1202571"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:21:43 -0800
X-CSE-ConnectionGUID: 2il1b/PSSOarH1Ts4DsjmQ==
X-CSE-MsgGUID: KY2jzLGGTlSSYN/I/jlIiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20980390"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 03:21:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:21:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 03:21:41 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 03:21:41 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by SN7PR11MB7089.namprd11.prod.outlook.com (2603:10b6:806:298::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 11:21:35 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%6]) with mapi id 15.21.0731.011; Wed, 30 Dec 2026
 11:21:35 +0000
Message-ID: <d7a25979-38be-4ab2-beaa-14f77223955c@intel.com>
Date: Wed, 30 Dec 2026 13:21:29 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2] igc: enable 100Mbps link in D3 if partner is
 not 10Mbps-capable
To: Paul Menzel <pmenzel@molgen.mpg.de>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
 <przemyslaw.kitszel@intel.com>, <jacob.e.keller@intel.com>, Michael Serajnik
 <dev@mser.at>, Andy Staples <andy.staples@live.com>
References: <20261230074104.1191843-1-dima.ruinskiy@intel.com>
 <92998427-6c14-4dea-90c8-261bbee22b3d@molgen.mpg.de>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <92998427-6c14-4dea-90c8-261bbee22b3d@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|SN7PR11MB7089:EE_
X-MS-Office365-Filtering-Correlation-Id: 72a9fe68-2aec-4440-dd63-08df66671072
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|376014|1800799024|366016|11063799006|4143699003|56012099006|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: fh+q4NlK/F9khcYiwOrAiMC5CV8d0ygWONX7QEyomIq6R0csfAdPbrIucaIxBzUu0h2u3T582iBLdeFgCO0CUaKxs1saUiiTf2PocrVEoNdazxhC7MT/G10u400WyDafhr5tbi9bwnR19+uM2xuw8/J/ApBCXsyRPxtIeoYvtdN8xsp8dxlPFYW8Q/jrHg3pulByZVGKGm6nKpKZ5gi6BbWvLkQHiIHkTer6HkMOkJbmwupQKauz4/NNKHWjKTmbji/RtaUG3nwRvgFuJVGUQmuZBDV/E6Fh1+3Kzbb24aIeUFRNvyTEvDctburxIx5h1Os2e5I/zB63lKRL/NzNxa+0lua4PKd2M3l3y9BCmYnvkO9hxV6R0egl4RqBYBuuhyLgca+yT3C0xrbRUFOh/QbHw1+Vm7pj5lcIiNwuttxObP3oAwuhzM0ERNm/S86Mhgz6PyHVyMOtIbLu5E/TYSXxorMQ8wqABU+x2n5psF9U3LuBNBQbuljbicBFYgLWoXP+UOk9sN5dKbkce7/6z2PW/SmVdVk5Q0YjfruWb0tCZpvlrcI+rnKQoz3W06dlAAmyMxqqazMMKzr/HaYBlOOagOFsiE7gboCsQpQ6L7ebdVZAPsAd2SKk0sCdIv/dyRd3yW7o4h7+dyJnXRzFeih3/NW9TFABtkonbcXoBLY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(376014)(1800799024)(366016)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cUdMRVEzWVZFSFNKQkRJZGFLNHlSbDU0U1pMclZNdDNJM0dxdjRyMnlVU1cv?=
 =?utf-8?B?S2lRSGQrbkdzWjVoTUR2TVkvQWRWNnYzSUdKcE0rMGs0d25uRU9vaEs4VXRy?=
 =?utf-8?B?d0pCcUZMUFhNNW9NNnViUDRxVHJhd1lFcnRnQUxMZHFBWi9pb2ZRMWErcFZG?=
 =?utf-8?B?cWtadVpJdjlGMHhVUDZRNDRTYW8yc3JKaUQ0YTBOb1dBRFI3MVpRYVExQ0dY?=
 =?utf-8?B?L1R4d0d1aGNreFlJeWVuU00xUDJTbHJHZDdOY1NRQkEvSGdFZXdMUDd3Qjda?=
 =?utf-8?B?SG9ObjFacW5PMWczKy9CZytMTU9lVE1VOWN5MVQwRm9nVkE2cWtpUFJuUHMz?=
 =?utf-8?B?cW9laEV0amxrdWVjQVBpaDRPbWVqaHhRTEQzeGJnSm44MlFYYmxaeGpLbysy?=
 =?utf-8?B?ZklvSkgwdlE4M0Z6L3dEeklPSndJandzeG5MeDVtMXJYNmhQTi93UzhPbHlx?=
 =?utf-8?B?ZGZKUFlueDZsMFdpakFHZnhSOGhTRGFDeUdaRXI4NlF6ZUxBOU9PdnRlcjFt?=
 =?utf-8?B?YVFWTU1JRitVeWxvb1FqL0RkdmR5R1NMRGV6SFN3RTVwdmU1QXI0YWdWSHcr?=
 =?utf-8?B?clU4U1hUdjlnb1R0dkgxQWpQNWpKTUZmb21TSVdjTGhwQndzVDUwZWpETWx1?=
 =?utf-8?B?d3I2SW9QMzFCUk1qTnh2M0FNa3VuYlNmc2QwTEllUlQyUDhMWG14dFUrTmJC?=
 =?utf-8?B?ZDZkbmZXcGFzUWRWMEpYeGFvdERKWHB3RTd6QlVZREU5MlV0dHVuV1VLWEU3?=
 =?utf-8?B?Qy9WM3dRNTVrVXdKL3dtaGJjeE5qTE1CTjVYbGUyV2p6RFc0YmswQXlUL1hu?=
 =?utf-8?B?aTFVUXhFenRzWkFWdkdsUjlzdGMram5XRzQybFBpY1ZuUW9oY1pSa3F3Nk9R?=
 =?utf-8?B?RUZ1WWl4S0N4VnZyek8xUjV2V09qTVJNem9EYTlnU25QQWFsOStrUCtzdmh5?=
 =?utf-8?B?dlVIbHp5VGxGeHIraUtXQy9GL242UkhGY05TRTdmNFBXVTRuaGVzZkk3c0lo?=
 =?utf-8?B?b0dWQ29zd1dJcU5qTjFSQk9oRDhpaE9tWi9icHRiZlRXN2kzTUJWWnNsYk1D?=
 =?utf-8?B?SE9sWHpOSzdkTE1rZExiWmtDV0hGUDc0Y3ZZdTNWMS9yNU9FZnd5NFZoZjg1?=
 =?utf-8?B?V0ErcW5DVXRIWU03cytQcHIzd3BqeVEyVENrWVp0TVVWNXB2azVKTVVIRzdo?=
 =?utf-8?B?cHZjTTRJTTVLa0tucElaVGtSSmlCNldoSUZZZmpJeU9TU1FmTktKUWR1RXVr?=
 =?utf-8?B?Q2RjaXRwRDVlVmNXYkY4Q2dEanlBSjNXaHRoQUtISWM2RTdLWUgrWEYxR0w4?=
 =?utf-8?B?RGhhazlZRWtTUmVSVHRsSm1Lc2FtR29TWmI3VzVIQjlyZUszMjFKdHIvOHFx?=
 =?utf-8?B?Vm4yMEk3bHJvdGdFNDNoV2d2MHhEMDdyU2h1SjFzU1ZhelBhTk5CclNzVEdW?=
 =?utf-8?B?d2I1SXA0ZUU1TFFkYVk2YlhKY0EybXhhU0k0WHNsOVFpV1A2WWw0bG85N3ox?=
 =?utf-8?B?TS9sd29oTmt2eU5PTDEyMFRLMFA1eEZKVWJSZFFkZFpnTU1CbDY3V1JSZlBW?=
 =?utf-8?B?UmgxTzIxbkpia2xVVnFkaHplVDM4bEtzVkJqMitLbHBKMkZRRXF2S3Bxdmxh?=
 =?utf-8?B?ZUlnYTJPNjZNaW8vUU9KZU9mRmdObzdpK1huOHpJdk9pNmdBSkVQcENNU1Jz?=
 =?utf-8?B?OXJUdDRWUGZnQlNQT2VNWk1haFlpZzZsZEpEMVhibzhLcEZvbjhGdVBLaExU?=
 =?utf-8?B?VDdnS3Z4WG84MTFWWk5JMUw4TXRJL1MyZEU2RERUVU5FS0VBaEFYL2pPaUJv?=
 =?utf-8?B?aUtaUUJGUzNTaUVqakxkdVNVM08ySDh3UmFKRmdZdy9hSHN3ZFh3d3JLdGpP?=
 =?utf-8?B?VzRTbjM1eWlaakJCNDhFOVJiMXNvLzBzcEpUNnRPd1pjbVBuaUNJMllzcTBK?=
 =?utf-8?B?Z0x2REl6NExUdytLemh1S3hkUno4YU9rWnRhZlh5TEo1WTJTbmRqTklRUmNk?=
 =?utf-8?B?dTZZYmxZR3ZZL0hzMUI5bXhBQVZMQjRuV0NDY2lPZzFQckI4TUtZK2JXM3da?=
 =?utf-8?B?Z21Qam9qcHFYbDdtZ2dhNUZGWkw4MzFQN01CdDRDZEM4OTZHS1dlQjJKUzJF?=
 =?utf-8?B?cWRJdldsZlAvYVpKcjJxRE5pVGRVVmlwakt4Y3FVYUxGRUlLSStOR0QxZmlT?=
 =?utf-8?B?WjBuRnJzSlRBbHZFR2hJSVdwYmVEQjZKc3QwdVEra3FFS3VRbDhMeFJPY2pw?=
 =?utf-8?B?UTdLeWZocWJ1YUplczNuYXhzS3hjeHFFUit2d2JsU3p4SWFaU1lrNmZJSWxO?=
 =?utf-8?B?T2hxSE5JZktrT3JhbDlVTWhDZEJMeUwzSGJFa016Q2hyLy8xM2Vpdz09?=
X-Exchange-RoutingPolicyChecked: fm0g760LM6CGuly6YGnaL9z5F8eBv8OUreJ/7bj7SXssZiuQRD9aY16UD/4ljO62fD4quRDRoS6WLcf+a/aCr0ZUMscbsSxcRf47n+J180xzZUxJrE0D/Yf4o8i29R+QUqrp6SoGk4FIoj1sAbL5cMo37/DralBx3gU/aHMbdSTbk0mlZmwVUElt5+w1cYlu2e1GTcrVWFSt5qMu7YAQ1aHnnPhrxPJOjhtxeoRGytk8nfE86Wzd6p1tXjuRhUVlYlo4SXFcHDln58ObL9GzncmBMPfyv5cu0D1vT953VmSyoYzcqmPlGapaVQQmmUskS8+wQoq5JFehec9tZodmjg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 72a9fe68-2aec-4440-dd63-08df66671072
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 11:21:35.6298 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1uyWScuL7+JtwM7Y++sGkTLxv6WWhZBHeXR0PDcXWo4GSFForKsDEreVfOwPbFnT5/+yKBadKDZQqFsmc/z8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7089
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/12/2026 10:33, Paul Menzel wrote:
> Dear Dima,
> 
> 
> Thank you for the patch. I only comment on things, that Sashiko AI has 
> not already raised.
Hi Paul,
Thanks for the review. :)

> Intel’s I225/I226 datasheet, rev. 2.6 lists in sections 4.3 and 4.4:
> 
> │ Link in D3cold │ I225, 3 m / 25 °C │ I225, 100 m / 55 °C │ I226, 3 m / 
> 25 °C │ I226, 100 m / 55 °C │
> ├────────────────┼───────────────────┼─────────────────────┼───────────────────┼─────────────────────┤
> │ 10M            │            345 mW │              363 mW │ 255 mW 
> │              305 mW │
> ├────────────────┼───────────────────┼─────────────────────┼───────────────────┼─────────────────────┤
> │ 100M           │            378 mW │              403 mW │        not 
> listed │          not listed │
> ├────────────────┼───────────────────┼─────────────────────┼───────────────────┼─────────────────────┤
> │ 100M with EEE  │        not listed │          not listed │ 220 mW 
> │              270 mW │
> 
> So it might make sense to unconditionally leave 100 Mbps with EEE enabled.
Your observation is valid. This, however, requires sampling accurately 
the EEE capability on the link, and we have seen some problems with this 
in the past (as well as with EEE in general, for that matter). So my 
preference is not to burden this focused fix for a problem already 
reported by some users, with additional logic.

If anything, it would be easier to simply leave 100M enabled always, 
since the power consumption difference is not very big. This is just the 
I225/I226 side of the link, though. There might be power consumption 
implications, and user expectations, from the link partner side.

As I said in response to Andy's original email - I did get complaints in 
the past from customers that preferred 10M over 100M. Not recently, 
though, so maybe it isn't a big a concern as it used to be.

> This is incorrect, if the partner only supports speed other than 10 Mbps 
> and 100 Mbps.
I have not encountered base-T link partners "in the wild" that cannot 
drop at least to 100Mbps. Even 10Mbps phasing out started only recently.

> It’d be great if you collected Tested-by tags including the test 
> environment.
I don't think I should sent Tested-by on my own patch, but I encourage 
anyone to do so. This will also propagate to our testing environment and 
tagged, sooner or later.

Thanks,
Dima.
