Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC6E606A325
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 16:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FGkv0eia;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HHBSoiKO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C16F60B2B;
	Thu, 10 Dec 2026 16:21:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nt379iSqY6xX; Thu, 10 Dec 2026 16:20:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B88660B16
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796919659;
	b=nBaIn4siqlHZW9pzEskExbI9E/tgqgqe3Yml/inHSnCy2S3AImzgWKItLYy6VjKLAAVm
	 sH4DzGBOEm7fUB0Gy7y/5sjYZ9fSArrcalMQaVerdEnc5zWTuzSrIpwNC27cqOPWpKfV+
	 qz80y0evmcl+7U3ldNKF/o3WW4U27etI6/T2eQ8SGsACfsJX+44EV3Amy1sfZDZ6arc0t
	 INRQCaexwyAL5xiDnwkO5N0bUqReUFSHy5QutHP2xm9nTlv0syTHOE7p2QuhQzpB8fNPT
	 1XAosQND8abLCk2zH2QJtcUU2vAUuaUEm3qLjmkQnRWRq3ZfxrLqvTMD4hPdRgfmVvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919659;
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
	bh=C/6WWS6hs63oTmppNfUrTrfEw0CQVugQbWbfQoW0KsE=;
	b=dJ0uYaCj68TfvCuqnNUlV8vBtqqnkdd09140mAY+c2JoLgZc9NiHQe8JiWrmj5INmJlf
	 /FNNbrsWPLCPwxVhwOo8H5D8C5XKTdqXS/cVci5hZjugGFJ7om6om4HQirh3b373NvJuJ
	 giO8eT9PiB4aCP5Hz9UQhDgpcksw+HiN11DglyZEQPWN2HGLKjkdKXPJ9PhiLtLuFEMxy
	 sr2AphOnC/e8Jl4vnF45yjA9gETDdhlYx+3PEDqcX1bIYTyvVxdRz0nGvrGexR2KjHkVO
	 rXVRibirB5BOo16XB2/0rCC9asbLccCToXdW9HVvKxs5bgpITfq6XvOpfM9RoBWVgeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796919659;
	bh=C/6WWS6hs63oTmppNfUrTrfEw0CQVugQbWbfQoW0KsE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FGkv0eiagB+9Asz/OZq8mt/eseoDTU2SVmOtsHJdy+xXooamq/MpYfgtIgwpQ8xqF
	 UxEOnq95+tCpAXwAojJm+uYIl29e3gY7Nd0AvRtZRrzRBHckWYCzq9l0hKGL+EOe9y
	 jFKZJBwBae1JgAUND6yBBnzyR9cs9xF2Y0Kl/M2pu3p5FVvmyXasBJpCDp9bFjMwXK
	 rVdcYG6K34b3sIvkPYQEB5GEaLWWw6sgOmTT0MjWye43ZIAx48BIa7wtH0Q2+FE5E6
	 cFGoRuLgl7iYmhu2A4TcP/qZA429W/7nJ7dVQMJnZ8trnT2BPN/bRaxmzJM6xjVS+b
	 Hy/ZsJBDH/d1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B88660B16;
	Thu, 10 Dec 2026 16:20:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E6BE76E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:20:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 205168207F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:20:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zg-wurauo4cU for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 16:20:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF72B81FAC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.18;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=HHBSoiKO
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BF72B81FAC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 16:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796919657; x=1828455657;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=C/6WWS6hs63oTmppNfUrTrfEw0CQVugQbWbfQoW0KsE=;
 b=HHBSoiKONN/ekJiUfkOxaydNEaZ4Yt+zpNbZ792ZCcQ8XCUP6xqAlB7o
 N7RRlIF8OHcdvLFRUo7fL/QQotHUoW/FAvUDxZJtVUL/zKMJaB1N2gZ0D
 byMK/Fy4hWlMIzaYh7ALYrREHcN0nGG5iKxsQ3tfyjlKXKtOS44yVEzTp
 aS6Q8VooWEH5lnxLvkoN/Z7Sv/tNSeZmS0NiS7Mxhzv94ht6XpXKXNL/Q
 Spk5Fer1alqcHwgFqct2Y5dM9v5/HwahYyvAROfWSX6jJx1hg7ZKEicDO
 rr7V1SY7kAMM44W3MjMG6K87hR/Nqv/dJ+e8bzC1s2H/MB8FvI9VebkS1 w==;
X-CSE-ConnectionGUID: ZPSoosHZR+CeC4VTWHUOzg==
X-CSE-MsgGUID: kqbnMGBoRf2l6nVImlfXDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5923174"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5923174"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 08:20:55 -0800
X-CSE-ConnectionGUID: XtOJcrI2R3umKLjyx/e7vQ==
X-CSE-MsgGUID: 1W5TXanHTlCuu6GLPle0BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15420818"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 08:20:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:20:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 08:20:53 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.58) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:20:52 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by PH7PR11MB6833.namprd11.prod.outlook.com (2603:10b6:510:1ec::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:20:44 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:20:44 +0000
Message-ID: <350f30fb-8d12-4e2c-a96a-08e0c32ae768@intel.com>
Date: Thu, 10 Dec 2026 17:17:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 iwl-net 1/2] idpf: Avoid double recycle on empty packet
 in idpf_rx_hsplit_wa().
To: Kuniyuki Iwashima <kuniyu@google.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Madhu Chittim <madhu.chittim@intel.com>,
 Phani Burra <phani.r.burra@intel.com>, Sridhar Samudrala
 <sridhar.samudrala@intel.com>, Brian Vazquez <brianvv@google.com>, "David
 Decotigny" <decot@google.com>, Li Li <boolli@google.com>, Kuniyuki Iwashima
 <kuni1840@gmail.com>, <intel-wired-lan@lists.osuosl.org>
References: <20261207025251.1774574-1-kuniyu@google.com>
 <20261207025251.1774574-2-kuniyu@google.com>
 <4dfc3063-fd0d-452c-903c-7bc15ff62d61@intel.com>
 <axn3mcefj1FwWgin@google.com>
Content-Language: en-US
From: Alexander Lobakin <aleksander.lobakin@intel.com>
In-Reply-To: <axn3mcefj1FwWgin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|PH7PR11MB6833:EE_
X-MS-Office365-Filtering-Correlation-Id: 51dac334-43c5-44fb-7e52-08df56d98a20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|10067099003|261021123027099003|261022105027099003|261026140227099003|56012099006|261026121527099003|261009223027099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: GrjAmyN9esi3c3BhYZESUx5+g3e6LtI/hY35MtBqxEtNg/o+IpbSTPSk01N8sXtIPaQKd5ZtBktlv8txlL2APblHfuxrKNGHmPR8PomYr9aQcNdHFlx9pLEjnPrtxAIXLClLqFSM+EByAb2HJ4wPggi5qVbyh03hVw3X+ZyerZNF0QRMWJy7DjHnV3QiMFpApGTPVuaPknLB/I7Rj6yHpv2KYwxhfzmpVAbWYQyCO70YJ70Iq9EdAQqnRYSKV1xp37CuLpMjB5lDsE2XTt57F3bvTpjLxczuWYLLMA2AfjQbLelUBRsAPX6ryDJWrRJhEtmEzMocz46mOXhCcHss+lwN0lSUrXFZdbpUxth2sqqI8rLtBR0+qm+gwRMW6BrcyJ+9nA6ax4ZVDdg1vLikYZR1n5CSySxBsuLDE0RKdlRy9aTV6+KJbN5VPqiuTMYcA4M3E8uBsJVPzKkTGV9xm0ijGsGQU2/5qjzHbSiGqxXizcFA/iO2ZJK7AhLy3MNEnug5BZA7/KS0P1QrRtLR3jsG+vGcjqnOZoeH9vneOHdi9nTq+UQtXCuOgRFiqwHa2kcN4ZRDYqgiH5bbdc+zAybjibUJT2Vz33Z+pb/gb37HaLcz0JBsrmvKAMGkP8vgfhgQ7s+lweMsZd8TELmnecsnAKKhCyFORHlkBzRT9Ks=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261022105027099003)(261026140227099003)(56012099006)(261026121527099003)(261009223027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cm9RRTVLVFJNNXF2dG9DdWRUeDFsMmVTeEh6K0NPWms3dWZpSVp4c1d4Z25Z?=
 =?utf-8?B?TU42VFMraHc0TXVoK2NKL1F4cCtRM2hHNkIxMEYzZHBTbDBYV2xVN0FQY1d0?=
 =?utf-8?B?a1V2ZjFaMWJ6VmVZM3p0TXE4a0p5aWplM001ZFkxcWQ1aXRpWmVrc3c0cHZU?=
 =?utf-8?B?TDVQODFZRitFUTZkVTM0cnlsaG9yVzFqeFFhZzJJcVVZT05EVmM2bW8wYTJX?=
 =?utf-8?B?V3ZEd3p3a3cyWHdVMWsxTi8yeis0eG8yZGR2S2pEUnNSUERrRnJ4Z1pBVXJN?=
 =?utf-8?B?clR5S3hYeVBhVFM3QnUvZEFMRCtPUjFTdGhMS054MzlxL2pZQlBmcW9ySTNn?=
 =?utf-8?B?K0thL3RUUkg5aFJuMkovRS80VmVqUlliWDVnZUtuV0w2QnVjaG5acE1icUww?=
 =?utf-8?B?eFNxQTBLeFBtYXVRVUMyVEN5YmpsWGN0MG9OTFN2Y05wdVBHeUtaR2orbkdY?=
 =?utf-8?B?RDFKbFpPdUFSTUJrR0s4cDgrSFlBY01BbHlaSENOY2M5UEtibC9hdHp5eUtX?=
 =?utf-8?B?QmtjdU1jTmh6aUp2TGZiVzNOWjQra0ZvbDExM3ZVSEszdHM0Y3RwYkNzUVhw?=
 =?utf-8?B?QzA4SFFFalN2VExRUmkvVisxcFhZQWZ5UXpuYlB2OHRCaUlzczZjUmlOVVlW?=
 =?utf-8?B?YUJMaUk0YkN2NzV0OFY5Z1pyQXZoWFZoVitoNTFxbUs0enp6TXJWNUpKZ09Y?=
 =?utf-8?B?Q1lXNC9mVHV1V1VXa3E5MnlraTJ3NDhlbFJUN2FYZGw2b3p1RFViZWUzMmQ2?=
 =?utf-8?B?NjVJaUNQRXl4Y3M1b3plbGI1c21UNi9rUGFvUlFSRnU4Tis0S3d0NXlreW9i?=
 =?utf-8?B?V3g4WkVhQzRkUXViVmtGZzdkcVE2TnNPN0QzLzdqNFdqYitxTGlJem5YUU5L?=
 =?utf-8?B?M3U2LzZrV0czWFFkQUFDTDIzUi9YWjlKa0xFeG5pamdUYUVpUVR5MnVBUzYr?=
 =?utf-8?B?VytMYXArVU9iVGZDMnp0VGkwdGVyaWlYMXNNNk9CRk5UMHZ5ZjkrcXBPNkh4?=
 =?utf-8?B?Ujc4V3llK2hOZ3l4eUh2YkpsOVRtbWFRM3lMSWtWQ3ovbmtWRzBMV3p0VWJz?=
 =?utf-8?B?NFlpWWIwSnU5U0NOTTJLVENJeEEzYzZNWDRPTlU5dFUrVlVHdEE0d2NIYTQ1?=
 =?utf-8?B?bEJtSjZJRlBYTTVvd0tVZVNwekIrbjdveDcrMGRvMEJKZUl0ZFgrcElPb0xW?=
 =?utf-8?B?QnV6aEQ1VmJDV0c2Y3F5dUkrU0dlc2RYSHR0TzBIemVpYUhUK29XMHdmcVBq?=
 =?utf-8?B?WmhPSXdBSy9tdUU4SGRDY000N3NKT09yQmtLUEFCejJJN2JHZzlONE9DTUJq?=
 =?utf-8?B?a0J3YmNYQ3h2bkR4MTk2eXltd2dIOFVYSTZadGFsdjh5QXV1TmpnU2R1WDFx?=
 =?utf-8?B?bTZSdjh5SmVNbFlkbFBvNEIvWHRmRUNlMU1ndmJzdkRwc0NSMkVNMDRhaHBR?=
 =?utf-8?B?OC9CNzNFb0tmanE0TTNnb2JDK0VlUlV3VGVtZnlWWlZUN055NkJsMzY5K0pi?=
 =?utf-8?B?bjU4OVVsVTJ3UmcyTUJkMjE4TU5qVDA5TU9oa1JYcGJRcmI0YVEyQUNweVh5?=
 =?utf-8?B?dldIVU80RklFZHNYaTU3N3cxYVl5bE12RUFyR09iWm9NMDc5RWljYXNjdS9y?=
 =?utf-8?B?K3BIbEJETC9yQTcwVmdiMTNCeklxaWdqNmR3U1RsM0F4V3ZCVUlya3k5SXJM?=
 =?utf-8?B?b0JJT0F3SUhLMEJqMXNRVi9WL1JONUxibFFmYmR5ZGdRL09BR0FhRlBhaDQ1?=
 =?utf-8?B?VzdBR0tXNmg1Y1F5UXZmanV3NGVHUFgrNHZNTnRLSjBIaEZpWE5jajA1RWRR?=
 =?utf-8?B?UkQvMVlpVllpUUdqdnBYeVZBU0hHSk9lakxmaTlXTWl1MFRZVVRCZUpjKzBI?=
 =?utf-8?B?aC8zVzdHbUdhZGl1N1ZOcDdvL284QTlUTFVkdDZDOVFndktUdEd3ZEhlR2xN?=
 =?utf-8?B?cUhMbThVd1Nyalo2RVlPWWE1VFVhQVIwUi9Ka014QjZmZEZEWXR1YTdLSWwv?=
 =?utf-8?B?RUZ4d1ZuRXdkRHRkV3FCYVJ2K2JaWnhqdEk1OTdPa1lEb3ZiM0h1QXNDSjJa?=
 =?utf-8?B?bUpoc2NFUVAvMjVMcXluUUlScjFaVTZUQjRvd1k4bkJjQUpVdisyY0RFUzh2?=
 =?utf-8?B?UnVOVk5KTWh3ckxxWDJpZlREenpwNkNtMTcvRjdkUHJ2WjNDdCthUTRaNzhi?=
 =?utf-8?B?U0hkTkpRY3pKRjZPZzh3VEFYOHdUQXNnbDV2SFFzUmVZKzI3eDJqTjZXTnIv?=
 =?utf-8?B?NE4vVnhrUjY1Y09RVThwSjRXU1E4YllQYzNrNWg0cHBIdWxNeSt6SlBBa3FG?=
 =?utf-8?B?cjEvUzNubTBnVHo5WllWVEFxNS9JU29wY1p3MTVWbU1vRUtZakx5NFpsLzVS?=
 =?utf-8?Q?shSt2BHc6ISGK6GY=3D?=
X-Exchange-RoutingPolicyChecked: KSLe7VQl92YNpmLOco19S/GQaFyq2t4ASzdBP7vPq0En/uUCsJnscV0WEZoszg1MCLj36LcsGH6RnkTqwwy0pDUaN7s5fUpQAEoZIp5ZJSpv2MgVcbhZnrV8Uj0MjEpGTWCJxQ5/iX/+U6e2lyFwBixh0aNONZXrjwPRQOXlpAy/1JM96XRYvVq2LQzy68pDSIdscVJcICGyJXtUSteIY8OZtRQ/SKtpcbyB6OHgJXvqqZHMX6aBlmF8Pvx2qsRLRer8YdREQwvtUgIArr+NcQrKcr7CHdwPvQFvpgcE3Mz8Chco3u1wjbwqwx3zvTldJQSWPv9ZRM/6211fnk9fWg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 51dac334-43c5-44fb-7e52-08df56d98a20
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:20:43.9914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 76yM+jaLn37jW/6ks2xREh7PJVb8kHjoLVjQw0UgTfOVLKO1VlRkEVZZ86neaNa7kia3eM6MLms6Zy6AVN6PBhV4sgJj/B8n/VJe5w0pH+A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6833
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Thu, 10 Dec 2026 10:05:54 +0900

> On Wed, 09 Dec 2026 16:53:41 +0100, Alexander Lobakin wrote:
>> From: Kuniyuki Iwashima <kuniyu@google.com>
>> Date: Mon,  7 Dec 2026 11:52:37 +0900
>>
>>> When header split fails to separate the header (!hdr_len) and pkt_len
>>> is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.
>>
>> But if both hdr_len and pkt_len are zero, then the HW wrote nothing to
>> the buffers? Is this possible?
> 
> I haven't seen it on real HW, but Sashiko flagged this double
> recycle while I was working on another IOVA series.
> 
> In fact, libeth_rx_sync_for_cpu() mentions and handles the
> len == 0 case explicitly, and idpf_rx_hsplit_wa() also checks
> !libeth_rx_sync_for_cpu(buf, copy), which can only return false
> when pkt_len == 0.
> 
> If that branch is ever taken, buf->netmem is already recycled there
> and then recycled a second time at the payload label.
> 
> 
>>
>>>
>>> idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
>>> immediately recycles the payload netmem.  Execution then continues
>>> to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
>>> calls libeth_rx_sync_for_cpu() and recycles the same netmem a
>>> second time.
>>>
>>> Let's skip the header buffer overflow path when pkt_len is 0
>>> so empty descriptors are handled once by libeth_xdp_process_buff().
>>>
>>> Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
>>> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
>>> ---
>>> v2: Avoid incrementing hsplit_buf_ovf when pkt_len is 0
>>> ---
>>>  drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 +-
>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>>> index e3a68b4e97d5..615e342a207e 100644
>>> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>>> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
>>> @@ -3698,7 +3698,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
>>>  
>>>  		hdr = &rx_bufq->hdr_buf[buf_id];
>>>  
>>> -		if (unlikely(!hdr_len && !xdp->data)) {
>>> +		if (unlikely(!hdr_len && pkt_len && !xdp->data)) {
>>
>> I think it's better to put the new check to the end.
>> !pkt_len here is way more rare than xdp->data, by putting pkt_len to the
>> middle you add this check for each non-head fragment. If pkt_len is the
>> last one, it will be checked only if the workaround is needed.
> 
> Makes sense.
> 
> Let me know if you'd like v3 or if you prefer dropping this patch
> in case HW can never produce !hdr_len && !pkt_len.

Hmm you know, I would keep this patch just in case. While I also never
saw both hdr_len and pkt_len == 0 on idpf, there were some cases with
iavf IIRC. So it's better safe than sorry I guess, with this check
reorder there'll be no hotpath impact at all.

Thanks,
Olek
