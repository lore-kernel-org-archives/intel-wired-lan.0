Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92879606A321
	for <intel-wired-lan@archiver.kernel.org>; Sat, 28 Nov 2026 20:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oosGRL7d;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NLoq5zon
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68A8580D84;
	Sat, 28 Nov 2026 20:59:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jew_PeAJA1da; Sat, 28 Nov 2026 20:59:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7DD980A50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795899588;
	b=UptI7SbGKhpK25N8F6bK+p5VzicN7S75oZ+kyqw+1K6L8fJ87PAkp15TQT8PU8jVGXsS
	 ZH2zcNik3LUZZoLeL3Y6GLKgfMqbNGBR35fPeFLD09NAOUMkPZeTQsPSRnBUf5WoEELor
	 XOgOQI0MCmOi3TtuPc9Ojoh9esIaF9hR59F+o30FsrJKVd2rS+2hQEoKweVAmey/U02OS
	 rUkNh/G5eXD/MktrDxODIYEfLxqXr5Uuqvk268tgUtTVZFMOmvmpAyxx/wssdUiTmDETe
	 ddptyLGnXpAmFHhmQ/lEEg4uz3QrVjblVEAW+3EUwR55lccZetepozAIr1dg7B8pUFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795899588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=ZwCIdz3+eDaMAZVrXoqXzgCpFdlt9A7pk3Eg39O4gXk=;
	b=JSzb867HtFXqGrGL2UuxI9w/n+w6Z6KajhjjRyenoMux20hr2ZpQfCbLHix5qYMNwzOD
	 oOS+yeiheG+tmzuz61GWuI/ZYNCbM5QgoCox51r769i4YSbSNQl8uroNXeIjlSXGlKcIK
	 PQvc+aYFKU3o9HCuyk/xcyVA2nPWsmJQ18Da35n1ol3QQVUkiS9zdjoVmhrONfHuJtzvS
	 bhCgV8A+slb73EfhZthAk8xTlQdd1C4lpNpexp91Nb0zEWEqN32ssyeLqnN+YXM2kZi2B
	 HtgoeLyj4xIzAPTdJX6OA2xNqdSbF8C+VgOkqnBt5IJgEUH5IqL2Gv2oKhGg+OMbM1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795899588;
	bh=ZwCIdz3+eDaMAZVrXoqXzgCpFdlt9A7pk3Eg39O4gXk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oosGRL7dFIiQi1blgzDNDejsJRL8hfrYNMPVkl9nbWvWdM18ju6cT+Zu27j1uPy+T
	 RMA8cRCs0R7SlR+p0mcAX0+Ig/FUpj06eDj+/bLuv6t0vam5VIcSMgj0MnVC9fbyWN
	 mljkFP4iivlVsXaguvjfzz7qYFIypk2XZ33SnccSuoaPm3/FmQ9WLpMDSw9c0APmiq
	 6QXiMV6DlvbV61l2MgW24v/WyZGAYDhGwrfd4Z7jpJmywJGuxYI2MgbdM0yf7Zv28h
	 tEjJXFT9nbLp9yGeP+mtxTtkyZa0Rf03X0Kss6Ue0n0/aIzQlOqCzN+fDC7v+R0fdB
	 uFO8XJdg10SWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7DD980A50;
	Sat, 28 Nov 2026 20:59:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 10423266
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:59:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EB14A404C8
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:59:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j-nPKXg928Nb for <intel-wired-lan@lists.osuosl.org>;
 Sat, 28 Nov 2026 20:59:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 31BBC40437
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=moriyax.kadosh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=NLoq5zon
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 31BBC40437
 for <intel-wired-lan@lists.osuosl.org>; Sat, 28 Nov 2026 20:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795899586; x=1827435586;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xRaJgIxgBFRL14ZELhaoA0/BZE9G/lLfSZUG0FYhTP4=;
 b=NLoq5zonbzLE9s7I5WlwO2k54U73hvZltCYlLEhzbWZza+ke3yAzPh99
 1RuCmc/X+qrDb0ky+ZuvJJJCM1NcJcbsTdImE4zJ4DKVOprVNNqKcO4IZ
 js6FFIrfg6FZv+c7dRbWR8NHxFlVkqWiGdqk1Ap+6yrrsE38XKbGwEgW/
 gGpYZ0zSX27bVaBs107/gSv/vZd1lH66B2rHPii5015LvGufv3miUX3P4
 LTuUu1jcnv/jkwViU2bPN0SLisEvCU4Vu9e7vzhhum7ETQQNqXSScaZvo
 VGsgp4+q2kw6r0pMB425syZNggsXj/hL5Jh9+P1np4PRPxBUv6fVZJz9g w==;
X-CSE-ConnectionGUID: 3xIB9zHOQ3ep/xkFbarm8g==
X-CSE-MsgGUID: /XskdyysQYqhqNzwG+xhGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4649349"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4649349"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 12:59:44 -0800
X-CSE-ConnectionGUID: WO/Mvt47Tc6sLXvuhX7gdA==
X-CSE-MsgGUID: iNwrrbP7SdaLIoLulS+iCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; d="scan'208";a="12402202"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Nov 2026 12:59:44 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:59:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:59:43 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.65) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:59:43 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 20:59:34 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:59:34 +0000
Message-ID: <03c288a1-ea16-4218-8404-11cd576a8bda@intel.com>
Date: Sat, 28 Nov 2026 22:59:28 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/3] igc: pad preemptible packets before reserving TX
 timestamps
To: Eric Dumazet <edumazet@kernel.org>, Paul Moses <p@1g4.org>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <aleksandr.loktionov@intel.com>, <chwee.lin.choong@intel.com>,
 <faizal.abdul.rahim@linux.intel.com>, <horms@kernel.org>,
 <vinicius.gomes@intel.com>, <sasha.neftin@intel.com>,
 <matthew.vick@intel.com>, <aduyck@mirantis.com>
References: <20261026091549.605810-1-p@1g4.org>
 <CAL4WiirG9+kP8vTNgSC=NfWA7eqnoDHZ6UMJ4bBEYOF7oNg4NQ@mail.gmail.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CAL4WiirG9+kP8vTNgSC=NfWA7eqnoDHZ6UMJ4bBEYOF7oNg4NQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::10) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|SJ0PR11MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: 201d61ba-56df-4025-8c3d-08df4d928149
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: ZxPbSwRIme4gAfLNoZyieAexMNncoq6YbWKsy3UE3NQ9fLrd05Cltzbe8Pa+Tj5jwuxySRngjCUqzztHS/eAXIeBTXpLTfIr043XCj9KTGvm1oMEEncdXXKSvsfs6s/u93hNu0waTttSu0q2KVE979LTM35gMUTgtCLkOfoo7QWvbl8PVy2uiOXbHlx9I17vNJbg1Cn3LMjfJ6PDftOibOxZmzSInwS27whc3wpK3qryCvjzBii0KQFpFjPdc1HzrUeLqqPgB8P80WGYhEYMvlM75NAPi63MjU+1sB8swZB8IguSv5j+evJqM8SaVGfwO+aXg+rkDE0tbNcdOtckuCwcoRLUS3cq1Ghpf8Dd6o1a2C5PcNjchshoX2TAvieh18wZ5ewaUUJI2xoxHpPAi5bmLwOPEd5hISsnd+NnzxkTh8DF/Dp2LcBrHsrkMjk6uYCGWaeo5s3aDxoToMDW4QZo+FwOndXdM34Wu33l1P0Jj3OZgbtFpeho0UdWU3h2h+z20l9y+lPSnNnB7Uk9trwulyUwAwp7YR9T7HYqFERVupo7bkVQIuw2Wd8O53u1hwra5cT5RXcclNzXpDzeh4aiR8VyWy8YoJtG/ONDXWTmXS+PEuOeehBGhIqQIftJUGFGuo5lOl/GMgPIayWmJSzrbmvipTe/NT8wjhPE6EY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4645.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWdhOEt2Nm10d2ZWcnJsYmF1Y3BMdkthWkF4U3Exc0R2TVRVQm82RTdyZXBX?=
 =?utf-8?B?REVMSWQwb2s4emhsQUw4aEdBTVdYNXYxSjBXWlcvcGFra0VLOU5zTnh5ODlX?=
 =?utf-8?B?OGx3NFEvVUpnN21FbDJIak5ySEpRUVkweEpQMGR0RGtoRUNnd1JadStKV1p5?=
 =?utf-8?B?UGx3M0hSdUhCUFlXNUpLVGNTOWFobXBmeklyWDlsc2xDUXJyRDNOb0ZvRlAv?=
 =?utf-8?B?UENOSkcrdkFvZy9uWkpnZGRXZElvblhOQkFadjVIVlF1b3FKOHpJUFpjRzdD?=
 =?utf-8?B?Z0hTc1hHTXdEclNnZnZybkV3NDNxeDNUZURsYUp1dnUzUTEyV2NtZDZtcmVt?=
 =?utf-8?B?YUpWb0JnZGlLNXMvNmxsZmw5Z1J0VEdIcWF5bjlWaTVHY0hRNFhnU3JUTEh3?=
 =?utf-8?B?UTZERGc4WG00SStXaG1GTExDQlVVMmhKMTI1NktwSGt2S0s0c0FrbGp2cmZM?=
 =?utf-8?B?RHZHZ053NDEyM1lERndxU2cwWFdoR3JVbEx0bXVkVEdxN0Vzem1jdkU0NHdL?=
 =?utf-8?B?NXNIYm9jaGErUmJ2MDQ3TFd3eHg4UllVd1BjUDlocGhtNkZvbkhKTWorWmd4?=
 =?utf-8?B?MmdUQVVMRnM1MU1acVZnNUhzNVQzWEZETUZ6b2lETU1KaStxVythZC9rM3pK?=
 =?utf-8?B?S0I0ZURZTnJpeGRLdm8zak9YTnBCTWVWbmxZSmRnSnpUUkJWcjYrUDhtbG10?=
 =?utf-8?B?cS9IOWczYjJrZ205aVl3RkwzTG1IVmtPVmowMmRSUjFubkxySHErV3FXeUhB?=
 =?utf-8?B?MVd3ZTZESmtudDVlRDdlVVZ1T2Vod09ZY1VCa2swaXBja3hEMmI0TjdQU3pi?=
 =?utf-8?B?eWY4NXptUHBZOTYzNSt1ZkE5NmhJYVg0UVhvaUVCVy9Iak5nTVZlTEZWdUFX?=
 =?utf-8?B?OEgreThDYmU1TjVMMlV0aHZ6dy80Z2VTWGxiZXJtaFFTMXpXV2hqMEh1UjVX?=
 =?utf-8?B?UEhtU0V6MnBuUnFjT2RaWFI3dTl0SXhxTkJOVm5nVU1KMWRzV3lGWXMxdUNY?=
 =?utf-8?B?NXRQM1o0dUlEUlZxQTVyRXE5Z2dvVkVydzFqQWtTdzBzMHh0T1hhL2pmQldi?=
 =?utf-8?B?ekpxd0lVdFF1c2JFTDdoYzVWZW5icjc5Y0lGZzE4UEpMWVc3TzM2UE9UZUM5?=
 =?utf-8?B?RExwK3NTVDhLc1pqMVZzSWhQVUl6anFnRmFTOVRXa1ZQa2YzVnJEaWJ3V29J?=
 =?utf-8?B?TnRsNmlqdHEzUzRpVjNLVjdvcHNqRzVsS2dvUVVNTUZvbG9DalBwKzhhT0Y2?=
 =?utf-8?B?WlBLRWJscnpSMDBLSWFDZVE0Y1QyNXVKbGl0VjVlb3IramFsTGFYbGJxVm1q?=
 =?utf-8?B?NVBwYUVzL0JiWmNkVVdaa0J6WnJKUHdsejk5Yi91c0d4bmxCcFpySk5oZzJn?=
 =?utf-8?B?VWkwODNqMWtwcFJKZEFNSkFId1lBbUxJb3lwMTNQTm43RDVKLzMrSmt3NG5I?=
 =?utf-8?B?RVR0ZUFCY2RsWDhsN2lVK3kvVGpaajRsS0QxRnd2T0FON2orZ0hXK2dVay9K?=
 =?utf-8?B?a1JDckVVRW43UGJYeW1ITWlIaW1lejE2d2tUSjNDOXBMTGpEd0V4Q1VDL3N0?=
 =?utf-8?B?V1Z2TExaWFhSNVNwZzZGeXFySFdibW9YWWJvcWU4cmZLSlJsQUs4d3h3aWE1?=
 =?utf-8?B?WTlNWDVtbUNVZ3pvRGswSVRDdzVkZGNhbmlZWnIxT1gxaGRsRjNRUERaeVJ5?=
 =?utf-8?B?aDB2ZGZqNEd5UjRaS09mTGlwSzJwbWdKSHM1MzdzdG13UFhpUnZ4djZmMkxQ?=
 =?utf-8?B?dXdYai9kOFd2UzNKTUIraXlaN0FoT0xoK3dyV2l2OUdQSkhTZlpOdDA0U05Q?=
 =?utf-8?B?aDRBblpMMy91aHZYSTNrN3p6eVlteTFsbjNPcXpDZ0dJSjhaZENKZ2FlOUZ2?=
 =?utf-8?B?MDNrVm1wcUw5amRKeUdtR0xZT0JLUVZLbHN2MDhtc2hQZkYrWE1nMkdVYzJv?=
 =?utf-8?B?RVJDZEFRSVJoVGgvVGFLdWF5S2I5WjdHSm8zMHZSMk1uOGJIeTBwVVVyNlNU?=
 =?utf-8?B?TjhFRnlsOHJCZXRUalBOTksxaUxjakFpckFoam0veUVFQnNROVVLSVZmL25E?=
 =?utf-8?B?MEtnNVJ1WlNzbVhCTG4xMlUvcjVHVGVPMWlJR3FDT2ZNNmNwUjdkKzV4dERG?=
 =?utf-8?B?NGgzUEx3Y0lFRDFIS29VWlJmWXRYRE5jRE9haUZJekEzWjd2QkZjSmcyeUky?=
 =?utf-8?B?UDNVZUt1Q3FzS3JxWFdKTGlwRmhDT1lua2ZTVEpSN0dOL1ltUUlBMnlmendU?=
 =?utf-8?B?VmRXZHAxTkFjY3BtczJEZWU0bk5HeGZ6endSSVY0VDJqK2Ixa3QvL21QdUJi?=
 =?utf-8?B?WjNDMTEzL25WU2dxMmhQOW9Hc3hiN0RrN1Yvd25oK0YwT01tK05ndz09?=
X-Exchange-RoutingPolicyChecked: nZBZiNdzzCOJyxbVijLS8x+MlzO/Y84+ONzQcS2zTTnTQKuqTKqQNtF2a6pohmcumVe7l+aKkF5PYN5XbWvgQUmH5UK5lknaeDvKBibj0bqXqnYqZ88Ce0H3pTm5kLFgHzq8wjK3rTWaLXCIctHdMFmgVZY9Qk6A2IVL09oeKeycfVDO/MVhbEE6OmUe764Qo7/NgeNHZ8A0SNR580JPiBCemr4XSwA8+0nfx9h/V//nqWjfrnY9upQOg1+3nPr9yN3w1GjGxndYY+8cXNJaASG3zcsoQLRdsyn8okBgmi3k63HFvg0jMtTE2Snxe+vKSdGuxHA3mKaQB4l8m+Ah9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 201d61ba-56df-4025-8c3d-08df4d928149
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:59:34.0493 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ojCpg+ygEnDRLNwhZOsuSmtAcOEvO0OVlMevnDwuL/KsChZh3E65Lnous4mjYQXZ9a3LVscpUUnkb2zt7UmoYThqEnSrdfqCki2fElSCyp0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 27/10/2026 8:41, Eric Dumazet wrote:
> Le lun. 26 oct. 2026 à 10:16, Paul Moses <p@1g4.org> a écrit :
>>
>> Preemptible queues require software padding so hardware includes the
>> padding bytes in the mCRC. Padding currently runs after TX timestamp
>> reservation takes an extra skb reference. If padding needs to expand
>> the skb, pskb_expand_head() rejects the shared skb.
>>
>> Commit c7d8bc3dd511 ("net: skbuff: don't BUG() on bad arguments to
>> pskb_expand_head()") replaced the BUG_ON() with -EINVAL, exposing the
>> padding error path. skb_padto() drops one reference on failure, and
>> out_drop drops another. This can free the skb while the pending TX
>> timestamp still holds its pointer.
>>
>> Move padding before TX timestamp reservation and use __skb_put_padto()
>> with free_on_error set to false so out_drop handles the skb release.
>> Preserve the VLAN flags in first->tx_flags when adding timestamp flags.
>>
>> Fixes: 17643482e9ff ("igc: add preemptible queue support in taprio")
>> Signed-off-by: Paul Moses <p@1g4.org>
> 
> Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
