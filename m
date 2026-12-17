Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7A2606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XOTjM4q7;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lcc1gRfB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AAB082281;
	Thu, 17 Dec 2026 22:27:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wai7SxM_td8I; Thu, 17 Dec 2026 22:27:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58CF1822B8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546430;
	b=iItDo9FuTwWoQfCzy/Yufcv3ORLaNSUeu7OZEYEszCfLFc7crIO7+TIzWcouRdQXgOiX
	 R7Sa2nBbQtzPepwqQfPtS3OcsWS3gJ8sp8Vqp8QjbfYpk3tmyrtwO+iL6k0IPlmg8UfBE
	 /GZkOyrAccg6CVbDjLjHZKq3qF61TuUt+Fz8+0kuEguUEs4Tso2QyFM2tsIrHOtyNh4Kc
	 jD7XsJaStP/dKYcBdmNr/IYss11h9DnjeFoy8PleseQk3IoqCBa4HTlLvTYuiIa+sUH8D
	 lBYLRbJGGDmglQIbj5n+QMa8/jTsBwXlD+X2yU7y7SemG1S/+BoCaXVVe6mNZ8/Y7PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546430;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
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
	bh=3fsorgL821a10Z0y7XEO2U8HyQQuG+76XhIHaL0k7jo=;
	b=ZVlUP5xNJStKMXZSZS0cuO3eeii6zR3yzMoV5T6vCq1yv5d3rIPXxnjcZ+yiHQ3HJkGn
	 6UzlmIVcMMolzArjS0xi9sluxeHCRy3bLRuJfzM471NIT3eCHb0qCqUQfs3p9Cdtb/dZ9
	 UkDGI+RJg7skihXuqVO5vNAUuCxOb5jNhh0k8I6HGBPLhPFbvpPs/V6IEpGGxyQ0jDRH5
	 bDgW8o09luNh9XDP/JoT4fUJe2NQ3uvNoJEmOJRp1u8GIeIqS2SgyaUzEf9YdvS+a0bHw
	 Kz1t6hK+iwsLnnAQ1MpG7EgrDfh8gRl1DHJV80jFpIbu8KpwnYlURjTKkiFCBKLPyHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797546430;
	bh=3fsorgL821a10Z0y7XEO2U8HyQQuG+76XhIHaL0k7jo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XOTjM4q73N6Ewm4Ekf1nYZqT7cTP5pQFPd4cTEWhVQExQjvG3lqzVRyVVkFF7BtFD
	 GEhT+4VPyEcMKG8hA8WNuEeBpdTdGJi/GAFDrNqrul8ygHL3b7xNicQi3aGZUyUcJL
	 GORIdL15K5UnxQarH4Z12Nc9/Gcxmbzvgr2Tmiu7Zjb9faun98EDcKeFsWQB9VuEhY
	 TiNsiKWYvul21KhA0JtTonSt2urnmijAZzxWThcNam4MaZUQJoWn+M4mfImK3Ci7VL
	 rsXe0b8h8hmuSaT3lye8VV0ztWtjtQ1o9eZMZ+F6H0cMcCTv3UQzCtAwtW3NKpd0Gl
	 oDzabKXncUkvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58CF1822B8;
	Thu, 17 Dec 2026 22:27:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B54B7D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:27:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B2ECC41002
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:27:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id djQuML0vy0Ib for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 22:27:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D722340D3B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.9
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.9;
 helo=mgamail.intel.com; envelope-from=dima.ruinskiy@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Lcc1gRfB
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D722340D3B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 22:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797546428; x=1829082428;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3fsorgL821a10Z0y7XEO2U8HyQQuG+76XhIHaL0k7jo=;
 b=Lcc1gRfBlx/1LRQJ2lxE2aIhSqg0Tn7BMwbPMMyvhhHjq39a5B4p6SPe
 xET5bUoHxvmGcJy5P6ZY5DrphP10J6E9Yds2dpxm8zzt5uh1y7OtaVFcE
 ftgQNKZZyoNwdjdDY6t1r6yAiXFouLfc5b4NnDlYANQy2/8ZRkrFnuF7a
 gu55wgASNr3oGsUEVQq8srNunJpLDaSW92N4JxGsqRD643J7vyQhEaPpl
 W72prDq5A+xgxUO+d6sMTVfdExyFHtvguG/5Od+QuqsNLwxcKsUCQjJ44
 0jggGhEKv+5qbrWM0XW3O4aabkfTarTX8/Ys98X/bJVnS6+zf833NJtBb g==;
X-CSE-ConnectionGUID: uJM0jyBDRHGZRt5enuV7AA==
X-CSE-MsgGUID: XFyB9ER8RTqWApOizeXT+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6562474"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6562474"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:27:07 -0800
X-CSE-ConnectionGUID: YtS/MOz9RdaIWRNuTYaGlQ==
X-CSE-MsgGUID: Ps4rRDJCTZOcURL+c/JDfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19518473"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:27:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:27:06 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:27:06 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.66) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:27:06 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by MW4PR11MB6984.namprd11.prod.outlook.com (2603:10b6:303:22e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Thu, 17 Dec
 2026 22:27:02 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Thu, 17 Dec 2026
 22:27:02 +0000
Message-ID: <a2afa14e-30a3-4e4d-8274-de678cadf830@intel.com>
Date: Fri, 18 Dec 2026 00:26:55 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net 1/2] igc: restore hw_addr on resume after a failed
 register read
To: =?UTF-8?Q?Fran=C3=A7ois-Xavier_Gsell?= <fxgsell@gmail.com>,
 <intel-wired-lan@lists.osuosl.org>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
CC: <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261205113710.1833153-1-fxgsell@gmail.com>
 <20261205113710.1833153-2-fxgsell@gmail.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261205113710.1833153-2-fxgsell@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|MW4PR11MB6984:EE_
X-MS-Office365-Filtering-Correlation-Id: d2b75a07-f904-4068-bcec-08df5c8cdf0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261022105027099003|261021135927099003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261022075727099003|5023799004|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Eww4wMTeGo1IyrpgL9lMdYPtyrCoWhc9gs6dVO9jyUKbPdl0Xv5KHlgxKWgpCwyJhMagILhI8JIJW/DKy0yZJHWpJAVeK3d4CL8pZ65MvLL4tyGhktW1B9AlaiGeTOa6xlh7ORLqO3ykcEc5YpQY6RL/kL8Ry9P3QmZ+0a7ehpPZrjOrnXFsYV445uXgRhq3Bq2Bttgcycqyc0F2PG/W7WEmG9rpp2lrhwLDDYXbI94gA43S4hQY6zmJIwyPjAypmquaR1MbPDrAaesH/ioCqtnmbZsTu1taOtD2HgBkf9lhI20suaRz2w4Mqfj1qBBUYSrBMF4I9fOWx0qRDKVW3zVKIHNM4R+ACgbeaKmTJ8T9X8jNa0b9tggogrztOMF/9+vp6A6CZe8CwCNEKnaPVV0/fmynbssn+qNTfRiY8hh/06XPP8r3TEncL7PlVQf8I52qvBrizUdaqn75TmPISEu6oNesgHBXSxrAjwzX5k1HwjrLCCSKpvcIdPGtDgAiylrzaVt94yx7EosKKawN6ah7LOpA3Ods8V2fH/2B1wboG9G4y/fXiZyZtNq+mh4iLJIsZVkzHvzx19xMPQwqCD0yctYu+VxNJDASEVPXa9sIdNDLXZE1WPJfO8DPzqQVPHFIJXxeJDPGTd9hpqAPcswYj1hH9LPLIWcfZ0DnVaM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5630.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022075727099003)(5023799004)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWNNamNZV1RqLzFpcWZYVVE1TmdibHZwdGhFWG1mbUtUZ0s1VXFQaGVKYU9E?=
 =?utf-8?B?VU1mbHZaSk9YWW0zSjljTE1MTDdyOEtwdGxYeVdBSE05T3pXUkpIRS91b2Fw?=
 =?utf-8?B?QnhEZmpNYXQybGgvOTRlb2VLQ2tBZGJ4ZHZQWHRTRE5wZzVnVkVGVmZ1dURm?=
 =?utf-8?B?S1VNR2RXUUJ2ZG9uQlUvQnRmMTdNTFplMWg5di9PVmsvR2hRczlmTnJmcVh6?=
 =?utf-8?B?SmVDbkhnOGhqUWNoTCtPT0VvNi83K3hFT1hBVHNuT1djVlUxYVJTSXI5bTZk?=
 =?utf-8?B?MHhia3U5YUd6TzJaRVc5ditSMVR3ZnpiNHhTRnd6eWlnSEMrMlFJQjhsR1hy?=
 =?utf-8?B?VTlRVzVKelNkT2JmSzRscjU1VWZ1ektnNjJzbFREOWdubkVyR05NR2ZIM2pZ?=
 =?utf-8?B?U21xcUk2dzlDT3ErYVlPOGgzb0dZenliT2NocUYxZE5RSXdBaWpxNkJDUFFj?=
 =?utf-8?B?RHNkSGlGbmNreGVEMnFTYzljUlNiUWJmN0ZYREl3MElEMzBmNGdSOFpwRElr?=
 =?utf-8?B?bHBjQ21HeU5yd1JreXlsN3YvWUpnOEd0MG1LQmpaZE1UTWdzRWJNekRoKzdY?=
 =?utf-8?B?ZEtzZ2cxc0wxYUlwQS9SeUxFWGxxaCtEbDFyTFoyWXdLSDZ2UkJkUWVEVTZ0?=
 =?utf-8?B?dVplVXJwbHpIeGpFcXlrSW0xa1NBNEFGc2VhbDV2QnpjZ01JYmxGVDYxUitR?=
 =?utf-8?B?MytZb2N0dlk4bmtmYStJMzJGKy9IOWEwaHRNSjZndG1QU0ZqQmthc1plNDdq?=
 =?utf-8?B?T29VNlovRlAxbWJvenR1TTVBK3orTE82UnhzU0xTNHNWVWk1Njd5ZVRPOWN2?=
 =?utf-8?B?QnRZSURkSUc1aFpXeWNseXIzZnVXVmxYdEEzdXl1Zm5UZ2xibzdNZTQ0ZDA2?=
 =?utf-8?B?Z3U5NkMycnpGblp5SVJJY1pJWlMzbHVGRUdUZHI1K0pPaU9FckIwaXZhVTA2?=
 =?utf-8?B?aWdla0tHcVpaVUtQVThxZUkrdDMzRnRZTlJUaDlYUytmeVFvZit2QWR6bEJI?=
 =?utf-8?B?NVNLbXNSdjRNZ3VselIrQmZMVEs2OURKZVNRNC9lMGFmbExuVnlGWm1HeHRT?=
 =?utf-8?B?N2RFSXZjdW5MTFNocU1pRE5WR0l0THp4KzFKNGtRUmVqZTNNQTduSUhJT1JQ?=
 =?utf-8?B?YjkzY0VyVjVuZTNJdDE1TndFSGg1dlNPeDdpLzdIMS84RGFzMHFMS2kvay84?=
 =?utf-8?B?MGdqVWRYRFpRLy90c0RNTjNZWnhhRzcvRmxoUVZCRlEya2l3Zm94K2FJZmhH?=
 =?utf-8?B?eTBKQTJKZlZjZ2tjSGdlbzZldWd5Um9ncXRzcnVmTWdBbVFkQjFjcEZyKzlH?=
 =?utf-8?B?RlpHRE94SG5VUU1wR2hRdEpIdDZRYnVQcVNhNWtjc213aktIMmhzdnRRYks2?=
 =?utf-8?B?Z01VelEwZWgycUhTeC9vTnM2WHJQclQ3QVYxNk1qa29kWm5kbGlWYTFKbzdC?=
 =?utf-8?B?YkVPRkFtQXNzNDBwQ2Y2bzl0bkhDZmRzRlZXS28rUFpvbUhWUUl2NHowMFRR?=
 =?utf-8?B?MHh1R3JDcjNkNHgva3NoVzdLMEIyLzVEZWdldjI4amlwRmswMXZBZkZQTm9F?=
 =?utf-8?B?Si9INERyNlJLZ2ZwR05BNDJub3JlUE1ac2FFL0ZORjhBSHVTdDh3N1I5Um1n?=
 =?utf-8?B?OXJkSkROWnV3NGVmcndCTEQydjR6KzJkdWJxakhFVVI1R0U3aG1jMWhEMHZs?=
 =?utf-8?B?Q2xQT1VGVXNUREg5ZklTZmRQSy9SMGNQMk4xc1NvaGI5aTQySDZwV056QXB2?=
 =?utf-8?B?M1laQnZwN0hma09IMlNBT3JPUUhENGpHb2RQR3gvdHErUmN2emV4R3YwWW4z?=
 =?utf-8?B?VWxDQ3dpaUZhNUxBTlBKaHh1RHlBcGFBb2ZXbURMdUNYNTkvbXdzb1VyWDYy?=
 =?utf-8?B?MUZ5VUxjQ3pQMGJYdlkxRVJyRW9jMDBPaFlUNUYzNWxHMXZkdTVlOFZRVjRS?=
 =?utf-8?B?MmlLSmpvdXJoRThqNjA0YWhYUTREeWRsUVNFTnlnQjB6aUdKblJpSnluMEtN?=
 =?utf-8?B?M3JrbE5nSFBPekVCbmtTNS8wMytGVk1QeFlITTM3ajZla295ZU5kbGJ6Q0ha?=
 =?utf-8?B?Q3o5SEY2Qkc2aE5qMFhQK1FZakE1MVdOYkNZU2RtdmFwamQvajduUWRMQTBI?=
 =?utf-8?B?WGFITjVnekE5VGYwMThPcHY1aVhNZG1SMG5VZ05RME9BOHhKMHJzSEh3Um52?=
 =?utf-8?B?UnVGWlpsU3ZnTXd3K0pWZGpwUzVaLzJnT1BoNFFyS3ZMTURtQkxqYlZoNGFx?=
 =?utf-8?B?RWU1ZW1YL1poU0VkekRTcFpzelFHUnlEWWtYVXpEemt4dU9kZGZINktBSWtJ?=
 =?utf-8?B?ME9lK3htYjcxNjdaOVZ5SVIzUDFqUHJoL1VmUHlYQmtrTEIxV2Z1UT09?=
X-Exchange-RoutingPolicyChecked: mPi9bpXQ3hBiLnbKBnhwQ+XKxp03TpNze7+xI4NkBf3EjEpBdtrzw/xCEqzVJaXcmmO1bML5feaEHmxKo4770yt2zf9fbqoa9SNda2PnAXU6y6cRCd261bSbjDvhsw7iu6CYNH7Uy8vuHIJj7rueD7Vj+hxvTNGgG5WYC9OFhf0MtuY9bmO5GS9EeZem941EV7hUX+JPV6uaYtPitgmwuO7138Tm+JjmG0hJovYHOd32OVGpjKNTl1Gx+TER6eOKa0Wfu3ao0dNlPjUtEOl6JrTcSJZ+woQS1AbfK1zjvFONUwotE7KAuqMjCqmw8yPgJQcqyjrJplYrRPWxs7TpVw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d2b75a07-f904-4068-bcec-08df5c8cdf0b
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:27:02.0011 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1CTu0V6dgr40fWEXdjpHl1bXAEcXI+69CZEnfO4HS3anmZQ5yeXLA/Hft354N14uHGYbwqMJ0gYVwUNdHPP35A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6984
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 13:37, François-Xavier Gsell wrote:
> When igc_rd32() reads all-ones from a register it assumes the PCIe link
> is gone, sets hw->hw_addr to NULL and detaches the netdev. From then on
> rd32() returns ~0 and wr32() is a no-op. Only igc_io_slot_reset() puts
> hw_addr back, so recovery depends on AER reporting the error.
> 
> __igc_resume() restores PCI config space, resets the MAC and calls
> netif_device_attach(), but leaves hw_addr NULL. After a suspend/resume
> cycle the interface is attached again while every register read still
> returns all-ones. The driver then reports a link derived from the bogus
> STATUS and CTRL values and runs into a Tx hang:
> 
>    eno1: PCIe link lost, device now detached
>    igc: Failed to read reg 0xc030!
>    ... suspend / resume ...
>    eno1: NIC Link is Up 2500 Mbps Full Duplex, Flow Control: RX/TX
>    eno1: NIC Link is Down
>    eno1: CTRL            ffffffff
>    eno1: STATUS          ffffffff
>    eno1: Reset adapter
> 
> The WARN shows pci_device_is_present() was true when the read failed, so
> the device was still on the bus. The only way out is to remove and
> rescan the device.
> 
> Restore hw_addr once the device is known to be present, as ixgbe_resume()
> already does. If the device is really gone, the next register read
> detaches it again.
> 
> Seen on an I225-V (rev 03) behind an AMD 600 series chipset switch, which
> loses MMIO access roughly once a week without any AER report.
> 
> Written with the help of an AI coding assistant (Claude Opus 5.5),
> which found the bug and drafted the patch and this message; reproduced
> and tested on the hardware by me.
> 
> Fixes: 9513d2a5dc7f ("igc: Add legacy power management support")
> Signed-off-by: François-Xavier Gsell <fxgsell@gmail.com>
> ---
>   drivers/net/ethernet/intel/igc/igc_main.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
> index 1fb5f3cbe93c..3dd2ee9a9011 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -7549,6 +7549,10 @@ static int __igc_resume(struct device *dev, bool rpm)
>   
>   	if (!pci_device_is_present(pdev))
>   		return -ENODEV;
> +
> +	/* A failed register read may have cleared hw_addr. */
> +	hw->hw_addr = adapter->io_addr;
> +
>   	err = pci_enable_device_mem(pdev);
>   	if (err) {
>   		netdev_err(netdev, "Cannot enable PCI device from suspend\n");

Reviewed-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
