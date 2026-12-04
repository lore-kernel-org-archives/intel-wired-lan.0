Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB272606A32F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 12:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DJBkRkQO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XcrQQB5V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96CF161B69;
	Fri,  4 Dec 2026 12:53:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 65X70AaoT0b9; Fri,  4 Dec 2026 12:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A3FC261B84
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796388837;
	b=qIGPsvQWJ2Z4syL1r1so8ek4i+5LP0gBT9RZnoLhADxVIQxrLFIAEaRRMrGO9DF7gcgW
	 M7yJw6DMRQ1ehAsHz1whOnuAgs+V+ZRnCddGAl4kjvsgeUxzfzwawdGCM6GxrXkB48j1t
	 1OzujBQbpUK5qOMJZ0lVcGyF9taQNPmtzlx63s87yWUrGGYpm0kweACzkI2vm2lXln9SY
	 i3NJZ8FS1Op6TjHIIvZ3G02jO3gNHH/Aq7cmsk5TzZdOQrgY+XP9tEZcYdYyeEmq5E3Ha
	 P3ACAsR/qbYeYhLt9ndWniRo/enmql1Rp4Artkcpws1RiK66tTUo17E0Mw5qNr6ogwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796388837;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=oP8HpuA9ReNkevPdwYe9lcSh3WCDiCaydzTEjGZ3sbo=;
	b=lBEo8YrlhAWtjmufFgJF/UA3JntmVgc3QZxPHp0LleRZDXfxAuIH2aGusuHXDjU86RGo
	 jSKgyVgylRCAjl2JlMu+OY/iMMaYMJqDEhAlQPWgZSy6EGp0Q06fVyYgJvg+u3+7jXUbc
	 CWJRTWaPQQ2wJKlIU1ShdXl28eYHJRLKl2JA7+sztn49dzMj4oc/SOSVhqqZLb5zIxsQP
	 U9a58DC9mCz2XeXS69o4lKG9vD59XqOrtu/c0B0lrMexrltZ51Lhk73m+izGgLDiaMiAe
	 9UREMOdiaXNv96jlpmXluq32CrW58i35OuIa5ksyEQQF1pvmX6i82qt1yAoasrPevXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796388837;
	bh=oP8HpuA9ReNkevPdwYe9lcSh3WCDiCaydzTEjGZ3sbo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DJBkRkQO10RIrXQ0IZU1WTAJFSmznDRtLV34AUFgzslKlCRi85AbI2FE4aqoEa6jc
	 2KZV6lHY4pvJey26yf9sxWnRd+HXQIfWt5o6gwWmGVozk8O7puKFq5zMAuEknrBY1P
	 7Pr8lkTyfl58azKUM3J9NlIv/LJdN/sO+lowFr2X0Z7ipoN+dffvdNDSLsjdRE7rC2
	 E8cQbZt3nDOnNnd/pxgORc1AIjhwnAj27gvinKh8Kj4pJgN6FBG3kXqbz0JejcSdJj
	 I+HVqZYc9C8HPM7nFq7sqlWfXEP0CTAHYcEK6RBGOabRZ6a9yIEOCDFmSRLjsoMR38
	 kzfwS+pgyB7wA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3FC261B84;
	Fri,  4 Dec 2026 12:53:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 18548E0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 12:53:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2627400A7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 12:53:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oj3bBvt79Zyo for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 12:53:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C833D40048
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=XcrQQB5V
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C833D40048
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 12:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796388835; x=1827924835;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=oP8HpuA9ReNkevPdwYe9lcSh3WCDiCaydzTEjGZ3sbo=;
 b=XcrQQB5VSpHohKt+DC4NqMhAi/91fX65UwBrZz3IYoADR8FDDUtsroZ3
 Htj+PFP+kgIcE430sAzT2vEKmeJyQygDwl9VWvaDrMfWvi6hYnIN2tZj3
 0KJ/8gVai/ztKVyq9J8hoF4ogMdV3vXyW96mD6p3gXKGNOeSW6NajoHEB
 e9pNwwKcPuDFZ33quEq5oXqV5VXnwY3UqXAR+o4bDq52R8EA3RZc7gIHI
 Ct90sDvUlZZABr4CUJlnclKDACoRx2V6/Ael9Sx9Jnb8TNi0oXGORrJ5c
 O2x+5xKQz88L+wqbVgcSKlH3NCbmOCUQmt0fjJtQ87vgUAY9fDp6isXgx Q==;
X-CSE-ConnectionGUID: 0bP3Xvm4RWyzSRfCvTFB8w==
X-CSE-MsgGUID: lhUZNLFSRdmxnE2h6e7kog==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5292212"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5292212"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:53:53 -0800
X-CSE-ConnectionGUID: f5pldYfzSIq10bsl7wMsVA==
X-CSE-MsgGUID: W2cL0R1ySa+6k5eeckl8rA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14278144"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 04:53:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:53:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:53:52 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.23)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:53:51 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by DS7PR11MB6199.namprd11.prod.outlook.com (2603:10b6:8:99::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Fri, 4 Dec 2026 12:53:48 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 12:53:47 +0000
Message-ID: <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
Date: Fri, 4 Dec 2026 13:53:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
To: <netdev@vger.kernel.org>, <pabeni@redhat.com>, <willemb@google.com>,
 <jiri@resnulli.us>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
 <donald.hunter@gmail.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <horms@kernel.org>, <andrew+netdev@lunn.ch>, Petr Oros
 <poros@redhat.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0069.eurprd04.prod.outlook.com
 (2603:10a6:10:232::14) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|DS7PR11MB6199:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ccab5ab-369a-46e8-3306-08df5205a332
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|10067099003|11063799006|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261102123227099003|261026121527099003|261021123027099003|56012099006|261022105027099003;
X-Microsoft-Antispam-Message-Info: FmFhevFmYc1wdyP98yzrU3l5nu+HRs7aw6vyaLU+nVjMsjgu0yhC/NWfVG9dmcwYym8EZVWwmsA674CN7VUlKUCDuWhX/BZDP+gJ1RYPi+bCVwBcmRgiRMk44LHeqrT4sQTmF2rDbS7XsP8Lrq0hboIzyvD9VOTHjteek4AXTTCHuTqkvwhkwQjh5Ki0LK64Dz3/5WB3QoHLBL9rPVBd9HRs9k0HLe60AxDXAqt2Yx87TTk96OSNTfnfvLebUWDIXIxn0RiIBEf1xlEzw2blPIB2VuTmx+MwB2a8/9D0OFbM9vKYoXUTSOvot/oreb5oZn6wndyK19q8U+wOAGD2QruczqLk6Mszw5Voa8RMQO/MarSaD2C+wQsF1sU8b20JzxcxcTNnrB/F3O/iAywBxV8a4x4iy+nF9Avh5gjKkrXo9v3J3AVRy6CBdcCbW9VzuSikC1C23zMaVAVfT9K4w1myf5l/5REqQHqdZHz1YEmDbOeKAsDhV8+ny1NpGtqwONexnyv9u6CQnZxltgyWiOG5nae/vBMJXagEOoV2W2E5ra7XxXqmDCRoLNgUFH6G5agEPoB933q791DXT+/kpCew89Fn3/wHmAaclnBI9MIfDDyHBLZHF0O+hL6G7Wtb
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV3PR11MB8508.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(11063799006)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021123027099003)(56012099006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blZsejZUak4rZDd5NkFKRkcrS2VnYXhiTnMxUitvL2FHemJvN3JFQ1FoLzJk?=
 =?utf-8?B?UEYrNTB4M0NyRnBNV3FET2RKTFpXbzlZUGRvelppdTdEVzRoY2lQTC82WDU0?=
 =?utf-8?B?eDNRV0xnZjVBeExqM09nelV4dGMwL3dmdDgxaTZlVjB1N0wwaWNacnVYalVi?=
 =?utf-8?B?c0xHMmYwSG1hcEYxcGVvLzlsTUZNTEdwU0hUUDMrNFcxMDRDK0xaZU1jOEt0?=
 =?utf-8?B?eFhUS0NFbEVqVmlleEdidVJxT1pLOHFOY2hnT3IwcjFNdEVpZUZxb09QNWI5?=
 =?utf-8?B?VktHajcwaW9PekZNNkVIRmJzMERuSTBBNzI5OEs4emVmd1p3Y2lZK3RKMHZC?=
 =?utf-8?B?VFh2Q3RmbVEvZzJMZTJiVWV4SWtEb1B4a1pmOGFqUUE0S1A2dkUrdFBlV1Vp?=
 =?utf-8?B?ZENHVmlnN3FrdFRCb0NzcTJCOHVVU2JXQWwrL3orMFoyNDVmbGpCL08rbWN3?=
 =?utf-8?B?RDBzRjY1T3Q2TExJd0dGR2l6ZmdBOXZLalozc0RySEptU0lJUU9vY1kvbUQx?=
 =?utf-8?B?MkdFNjN0cU9QeWdRUzVETVlDSkhVWWJyRE1Ob0xmblNwNWV2MEQxK3VLb2Vp?=
 =?utf-8?B?ZFpLOTlOZ2hqbFZ3cjA3WDBYK0h4Z2pWYnJHZkxYSkUvaHdJYmxtb0s3U3RL?=
 =?utf-8?B?SHQ3UU5Fc3U5QVFCU2FncUtzZ3QrZFdVeVR1QWQrTGYyckV1SklqRmZzNEtU?=
 =?utf-8?B?SnZCK3ErNWRLaHk0SW5JTjd6dStUNEtnU3dIdHl3bW5tZTI5c08wZmJKZ3pj?=
 =?utf-8?B?Smg0aUJGVkE5dVB2VzZpU0hITWI5NGhjM3Z1S2RpWGVBOWhncldveGxXYkta?=
 =?utf-8?B?em5CODNOZ1FqYVl1dHRySnJqSUk5S3lGdEV4WWZGWWloLzU1TzhidGZ5M2Fy?=
 =?utf-8?B?ZjlZRUFJdCtVcjZ4QUJEb29kK1hvc1dwQmNQQUl2R2VqY09MR1pGRG82NTVt?=
 =?utf-8?B?bXV3TjI5NDFTbkFRblZQa1ZoelZLYXhQTVBmOW4yazRYc1dsUE5STytMVGtn?=
 =?utf-8?B?blZDS1NRWWF3SVBFMXArY1kzemhnRWw0OFI3YmROUGNET1hpaDNQd1lrME9K?=
 =?utf-8?B?eWdhS3MyRzVHTmoyMmZGeGltOHBHMGphTHFoZnFLZ1YxcG9WcTUyVFlFMCt1?=
 =?utf-8?B?cWZRVXhlNjVPLzBxUjZ4NjJlelY1Mnc0NFQ4YnNBMUIvaHNxeVpsOE5uYW1s?=
 =?utf-8?B?bmJkSldsN1lJaHJzY09SUFF4YVR1Q0UxWERvZkpwbG4vQzBCMzA4K3JIWUdm?=
 =?utf-8?B?TUZlUlhJVWl6eGxBakU0a3h5ZWpYOFh2Q3U4Ky9kaXdZYTNVajZ4UjI1RUJZ?=
 =?utf-8?B?TTFlSkR0cTFwUW1Uek1JUlNBQlU3Rmx4dEUxaml4YWU3dnIvMmpIWWNieFpu?=
 =?utf-8?B?ODZYZXpGMmpBcGZKaE14NlRQbUVndHM4angwR3AxN1RNRU9paXovZzh6UmJW?=
 =?utf-8?B?enF3QXNXSDRXTHkzVmVMN3JzV0M5YnFOd1JxUGwvZEtqMDdUK3IvU0thY1Vw?=
 =?utf-8?B?VEZiM1gzK2tQU3RIT3hEL3lLVWIrWGZhRXhSOHJOWFJEaUxDU2tsMFJHaWVq?=
 =?utf-8?B?VDZCTUkvcmJJemJOZURBSVJ1bXBGWEhFcHpCbWpxRm1UZXgvWWR6RGUraDBF?=
 =?utf-8?B?UngzUkx3WVZLSldRZU1PcXFqNkl0OVVJYVY2a1RsaWhWeGxhSXNMUW50cW5Q?=
 =?utf-8?B?eW5HNGorNnFEUkk0WHQzZFZ6N1U4d2RKUW5NSjV6akFrd1RWeDdsdmVmK0M2?=
 =?utf-8?B?ZndYVjJUS3Q1cTZxb0xiMVY1N2FUNGVjUll2aXpWRDc1bzk2SEsvV3FTb0lu?=
 =?utf-8?B?LzV6cUJPWFRnY1l5TDk3K0hSbEY0bTVtalBBdEp2aWFlZ2JsVWdYZksvT3U0?=
 =?utf-8?B?UUVJK0VCQlRwWTlxWlR4cklsaTFCdEhqRmZOR2MwQVY1ZndNZUNwdjhnMWM5?=
 =?utf-8?B?R3NlcFQ2bTBub1QzdnFseFA0NWNBVjVoK1QrTnk5ajBWQmYyeTk5QVNUcUti?=
 =?utf-8?B?bHdGYTZsaWpZa2ZYWG1HT05sa1lEeHB5bDZacWZqTXhaL0ZnU3Z5c0FZTXV5?=
 =?utf-8?B?dXdkWEYxYys2UjZ2V2VvWHlnc21tb0wvZkN2VDJUejBFL3NrYjNJQkZEc04r?=
 =?utf-8?B?ZnlXZ2ptVE01WVNRNm04NHg4WjI2Q2czNDh5Y1Y2UkRHdlVxSVdkdWl6Umcw?=
 =?utf-8?B?SExrZE1iZFNGN0cwbUIxSXZPSlh6SWtJYUdVdkxrWXpxN0k4eW1UQmtpUUNm?=
 =?utf-8?B?UWxibUFHQ3FYWjJtaWZXaCt5ZnFKMGN1a0dUODBqNEhDY1dONVlnd21xS2J4?=
 =?utf-8?B?UU9OK2R0Rm9tSWRib09yZ2NGT1FxN1FxRHpldUNtdnZZVG9QV0ZPYzRJNitp?=
 =?utf-8?Q?Lq2Fn39U8qXCOP/I=3D?=
X-Exchange-RoutingPolicyChecked: BRTUEMvRbwT68wvHvnxwSi9eRf98eQ+L3Sb35hUunAtk6GCUH8HJiJo4h0HxDcE/iG2CgBtmJEhabhmOTG2qSqR1MBWPXoTssCr197cLP7qlqYjmpxb2nGceRuwYf5Oc1osCUNlh8PY06jS1MmQacxhDaiBBaB0YB9yFQEBXQ5tsAmDr9GR8fdkR4Lu4TeJfAk+f5zMxfl+IB/pY2fvsUC9qVYsp4c419yOiHrVwNMVs6UHdVnMSGUGFygWi5jDvKZHqOrp9sjJF9Zlb4nbFP2Oekqa9jlmxCrHe+XeP9ouWv3oZh8tYZMktUQ9e7lTYq3bCgVvtUSpf5mty0dXa9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ccab5ab-369a-46e8-3306-08df5205a332
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:53:47.7792 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4hoqryg8k8M4cDLdooPrP8y4NPNcdG/NChRu2FuB6V7SiJ1rsjnDZBEzWh7xO5zmYq7hAovT9eX3LXC5o1/EIiAgusBUtAVwMZGMMAi5ZLU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6199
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 1:48 PM, Przemek Kitszel wrote:
> These are fixes for problems that are already there upstream, found
> while working on the XLVF series for ice and iavf (more than 16 queue
> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
> for net first.

summary of sashiko feedback:

ice patches - no/or pre-exisitnig only, please merge as-is

devlink patch - too many bytes allocated for same netns handles (8B),
please let me know if you want v2 of this patch or its ok now
(more precise allocation would result in more code ofc)

> 
> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
> between ports of a bond: only the queues with a valid TEID are filled
> in, but the command got the number of all of them. Reported by Sashiko
> on XLVF v7.
> 
> Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
> a VF, which could race with a VF reset started by the PF and oops.
> Reported by Petr on XLVF v7, XLVF also extends this path.
> 
> Patch 3 makes the devlink dev messages fit any number of nested devlink
> instances. ice already nests one for each subfunction in the devlink of
> its PF, and XLVF will nest the VF devlinks there too.
> 
> Known, not addressed here, as XLVF does not depend on them: the MSI-X
> change remaps the vectors of the other inactive VFs without their
> vf->cfg_lock, and its fallback to the old vector count, after a failed
> VSI rebuild, can fail too.

sashiko has not bothered to read the last paragraph...

> 
> [1] https://lore.kernel.org/netdev/20261121230123.316391-1-przemyslaw.kitszel@intel.com
> 
> Przemek Kitszel (3):
>    ice: move only the valid VF queues on LAG reclaim and reset rebuild
>    ice: lock VF config while changing its MSI-X vector count
>    devlink: make room for many nested instances in a dev message
> 
>   Documentation/netlink/specs/devlink.yaml   |  1 +
>   net/devlink/devl_internal.h                |  2 +
>   net/devlink/netlink_gen.h                  |  1 +
>   drivers/net/ethernet/intel/ice/ice_lag.c   |  4 +-
>   drivers/net/ethernet/intel/ice/ice_sriov.c |  7 ++++
>   net/devlink/core.c                         | 13 ++++++
>   net/devlink/dev.c                          | 48 +++++++++++++++++++---
>   net/devlink/netlink.c                      | 14 ++++++-
>   net/devlink/netlink_gen.c                  |  1 +
>   9 files changed, 82 insertions(+), 9 deletions(-)
> 

