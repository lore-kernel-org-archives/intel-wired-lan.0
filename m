Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B40606A69E
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZxvbWSHu;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eugVZktv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04FE26FCD2;
	Wed,  2 Dec 2026 21:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C9YsnmegIbWw; Wed,  2 Dec 2026 21:58:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1FFF16FCE0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796248714;
	b=LQz3HajzF+X25xjoTDKQ4wbTpu14LTIUDe2M810x3C89wS0nzI7rHkA53h108FkJmGDA
	 7Fe+tQrbN2DBWVj+JRsbAifTHdICRsvaGLKGUcLHllF7WwcZrH6oxNLAOozEH1aaOz9V3
	 PklJZQ5+cmCTIcEnk+9GexWsvp371uUiKXi/ZYaLVvP7bzrIBrFidWyTom8m6YfGfzbFg
	 s8uOMiuN7DHA2txolXLuRzAvNyq+oB5/znLjzPrnQPGCLFevuJ4jxJJtvVd818g92R6BB
	 6YD9f/cMf2M43ctgRA2YM6z1c/5dV60TfCgYdOU7mAA5N9RATFFTXao+fBugsQLG7Vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796248714;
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
	bh=ByIaLkBUr49od+Qm25V17Pjv9Hk9Gz7FAHC5tWETHf8=;
	b=IEgrG3O12e8YlqVhcW0dHWhcdxaVD5g9kQQ279NPTff2AhjPLeurchqxfjBadtBVz6w2
	 QFAzfMegg7cBZzQ5dPth+NqoBpI7FtjpQ3DNs3we0MwVT7gYtIjQRfqqq8jvcxcRQqiXa
	 3t2Pamu4sfdl/WfjR1XCO4IqYdf9dbrrvy8oKKbVfuyxgt95XtsqmLykw7Ypz4xNcdryD
	 ajGYMziaxNgu4IzMI+ceJC8QC46mEeF6N3EJv5CNB9OjWfMfKPCPofge1tz6Y9AJ8Ij5o
	 uXBzzt8OtGNOJ1caD+4VNHCSbfkpgyvi1BLu3hd7g500///1+zVk7fqH9CxBigipUng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796248714;
	bh=ByIaLkBUr49od+Qm25V17Pjv9Hk9Gz7FAHC5tWETHf8=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZxvbWSHuNoOgqcFW8PTiARsjwL5v2v+7kqY6fO89zeYBB55EffMPkYSCije0XmbbY
	 KbflKfhg2ovcgdZxzsbL3lf9ewr5omGHmjnF/iF+ewqs4BE7cW/9NaR9sCT0BHXTT3
	 yrGvxlPYs6akpgyJn1c62pfJTDTpDYNNw/yN1KqLivSquMLjvyqWE+Tr4wmPHzGog9
	 OyyuqYywIVYGwNyhkhaIPadF9YWKayDYqmZeUU2GZ/sisUcvz4xRbsBn3sxk37dWr/
	 XQYfQ/k52yJSKeMgNGt+Lo+V5DSn826Tn9Op84kNYQRpLdO9GQfIAd3stPs6SU0FFm
	 oEHKwKNmoP/9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FFF16FCE0;
	Wed,  2 Dec 2026 21:58:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A22B3C0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F91385119
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:58:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bu0dvW867ubb for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 21:58:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 22113850F4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.17;
 helo=mgamail.intel.com; envelope-from=moriyax.kadosh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=eugVZktv
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 22113850F4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796248712; x=1827784712;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ByIaLkBUr49od+Qm25V17Pjv9Hk9Gz7FAHC5tWETHf8=;
 b=eugVZktvfu1qbP94GrXTO3INrFqu2diKOonwO1Q9cgKWEmgmGIZJmavT
 DAVRvFfbtM3N2arJg19l1B5q8jiyi49uRtSrPVJTj5QLvZzMCvPRhEmB8
 9DXEOAgibm5PIO1GCpcYz578jIZi8yKvYlTi00myd7wlH7ZySN+eIs6VV
 W7FAd7ns+vQBqP5kjfJYAixSY23PPHVidvgLF4eCsXEFWGfnGmHNdxTUz
 wfL1uZif5DuxU7B6ftSfQRknyh6KbPzjbbXW3oEwowi4aEG+7q799Gw3V
 EhkDdhsDzYly7RDG6mA1fzXuXJZn3vdw6lTVyj3bw52DHitOTsYRqVNxC w==;
X-CSE-ConnectionGUID: PeD7tGDdTKu7vwXjiKHuQQ==
X-CSE-MsgGUID: hspGaVYiRfKyvpKaRgEY5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5192943"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5192943"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:58:30 -0800
X-CSE-ConnectionGUID: LYgJq0QJS1W3htvLMagLfA==
X-CSE-MsgGUID: CtyDal19T/6iaAW0PqkVuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15283768"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:58:30 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:58:30 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:58:30 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.51) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:58:29 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by LV3PR11MB8579.namprd11.prod.outlook.com (2603:10b6:408:1b6::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:58:25 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:58:25 +0000
Message-ID: <2664f155-5266-41d5-8062-b1f21b71751e@intel.com>
Date: Wed, 2 Dec 2026 23:58:18 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] e1000e: rename init/exit module functions to avoid
 confusion with e1000
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Filip Balluch
 <fballuch@redhat.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, 
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20260915122639.64936-1-fballuch@redhat.com>
 <IA3PR11MB898663C59013D40EDCD7A386E5B92@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <IA3PR11MB898663C59013D40EDCD7A386E5B92@IA3PR11MB8986.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
 To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|LV3PR11MB8579:EE_
X-MS-Office365-Filtering-Correlation-Id: 3b6dc737-aed8-46f8-1d9a-08df50bf63eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261022113327099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: dIZ+dKrYoZYfswmw0sCvtg+sIJw4i7ZHiIjlFWr8o0sO6OKtb21DvjjNLICrggI6E9+qrRDpPomdnR6EFdN0lF3g5Kk4BRh8tl2i/OgfgZgZF4bfBQyJJQrM3ECG5x6cGCsEgoMvrTjgxpE9RMNOXwIuU45pZ6PMkaNh85eBumwOgPg8RgZiTYz4nuTc/SMToH5/4tlBuN5ECUkMRAKDvj+9gaJQprEQFi2ypqWuhPoFNkaipU/U2Qps7E/JLPWGI2guXVSTw6UnouZ7Qoj4rMrr4ROM3MSjgPK2QXTh/hHU7o4l/HwuWNoIEim25JrBzgSFmxpD6sJ7i53qRxGU3ctBbpxQxdVe5SElXmRtGWNIyTUphDGEysqs5/36EN9gqhkgu8W5HtYQdEy2ZhyTcc5FzVJ6F2gQRvY2R2iOyjAhecNbRqFKgpA4xP/tE0gTkWmVc5GvVK1RuceGB7/OWEC8mt4R4uHVg7w7arNwNvhpGp8hA8nytQ6XsWfrdCoDEz8xRbp69ayGxqyTYdIxoHA5mKr0OKVgf7oRUSHsVBr+UUYxbJNR44NhWGaxpkKeypAcHKKNxQ1rcb9/ySOy92UihY6gK2eLr///1QE2QGBkcZWOXKVXXr3ke5D8i4ff5imJQKRObcsbDU07TBtLYjJVxSzD57DdwF+7bbOiaG0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4645.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022113327099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SExVcVZGcU5OZ0V6bUd4dkZGTC8yVHBhTkdRL3NxQU4xenlZeUlzQTNWVWxN?=
 =?utf-8?B?UEtlZ3Jjd1hIOS8vR2JBdFBoS2l6Q2I1SFZacTlaVzFvdlVwcDVzQW8yRXRM?=
 =?utf-8?B?cDVrdEpnQ01CQ0Z6Q211RFBnZUFtY3gyUDMyck5xS09xak9aVzU2TzZPa2lQ?=
 =?utf-8?B?R2dveXdwWGRrcis0QVJ5cksyMzVrbEtWV0J5K3hiMFJoeU9VUjFXRGtSZnE5?=
 =?utf-8?B?MTFEcW5jY1JZV2ZZd0c2R0VRV2VUQlNTdFpNTERXTmFobjRETXdmcDNjOHFE?=
 =?utf-8?B?bnZRWC9RN0ZTcHpXbk1hUWhwcENxVjFPY25HRjBjU3ZpQmVHcnNRZU5MWUNF?=
 =?utf-8?B?a3VnZ1FGR2xFVjlhVyt6bEtQMG5vSEZYajhpTzM2NEE0MGhONUlxSUpUM2kv?=
 =?utf-8?B?ZkNrbGZ5UEExUkFlL1JkSmVFekhJbStnMHdKZ3ZRSk40TGxFY21PNzJ3Rnlp?=
 =?utf-8?B?Qk5nY0FML1dkNnkzREd4TnF3YktGT2dHUkpMRUptUVRlM1VxQitZRlhBUjRk?=
 =?utf-8?B?VW42MHRWcDJMNDM0Wlo1Wi9VbERlVCtSN3VMTXNCRFZjbVZBUVl0SFVPbmFZ?=
 =?utf-8?B?dW9vSFdHb0xJZUZtekdDcmxmRjE0b0JNZDZzUXBneDBhTkpMMlJsSmlqMTdQ?=
 =?utf-8?B?aUpmeUdFNGsxR3ZHTkJUWFk5aWp4NWhaSnlyenNlS2Z3SE56L0tVRjRUNk0z?=
 =?utf-8?B?NTd4UDlPYm9STTAvUkJCcDFrbnlMRXhYYmRGdDhaNVRtbjBIa3krTlAxdkkx?=
 =?utf-8?B?ZGRLWFhNL3Z6YmZoa2RaT2sxKzM4eWYwYjRlY05RZ3NYSE9LdzV2eU1CUmdT?=
 =?utf-8?B?U0tuRmlQZ1JiUmVjcFRCZGVjZ1NGUUtzZ3ZOSXZvNFNTMnpZNWt5RlZnKzNE?=
 =?utf-8?B?cmsxb21YeHh3QTBXejFJa3JhVmI1SVlTZDRzRHpWZnAwbjdIVzIycTRWQWhU?=
 =?utf-8?B?L0gvdENxTHlkZzNHVjhzME9xZEkvL252SDBVN0JpTkFRbzcwVUlMZnZsUXNS?=
 =?utf-8?B?NHVzYnY2L2pBUllzZHFIM3o5RzdZZFNPSWRsOTN1Y3FEU2d1Wng4MUwzTHBN?=
 =?utf-8?B?cVpLMThEL0NkY0N5R0xnbVd1cG9Fb094anhLRWlpbmNja0tHdUhaMzB3MkNT?=
 =?utf-8?B?MXg3dEVtMExUZnVqQUpXQndOOCtuS0NxdE4wSXVwRjQzc0M5enYwaU1tZHBB?=
 =?utf-8?B?Y1ZRaFFUTVFSbnlJb0YxTjM4TlBkb2VRcWVubzVFN2VENTJNYnc0bWtRTVVR?=
 =?utf-8?B?NzRxRisyVVNhTmRFQWJKRmRtaHQyblgxRG1kSDFCNnVLU1kzSFY3c3dVcjFC?=
 =?utf-8?B?K0p0SnQyWWtKWVJvZ2JZMmJxQ0VOMHZwS0RhWUpSWm5GSUpEQ24vNHQ5dm1t?=
 =?utf-8?B?a2hBc1VmRDRoWHM0RTloR205RUtIT0N5RUlXWnFyMHBQa1JVWjg0S3d3dTFj?=
 =?utf-8?B?L3QzTXdxd3JEOWM2akw5UUZGZWtXQ1RXWUJiL2drMDdCcnBoVUJja2RHazB1?=
 =?utf-8?B?dU9yaklKQnJWUFQwWU5DRU9TLzh5aGF5ZEVDcWp0V3pzQmwxdCtqQTY3bGtJ?=
 =?utf-8?B?aWpESnN5OWhRdExQd216UXI4aXN1WG1xQnFnVUF2V2FZeCt3b0lVVjJjU0dS?=
 =?utf-8?B?SGJZNVRZVEk0VFJIbUxBQUVpUUVjbzJiNndZNkthVjdmUEh1bFJHVXpYR1Bw?=
 =?utf-8?B?ZHhjcmdkamt1c0JINlVJSzUwcmJLWVhQZ3lsQVp3TitnYmtFdlNpYmRJUXcy?=
 =?utf-8?B?MGEyUXpTYmdtVTE4STgvM3RNSWExTHZMaDR2cnE3eUlIZnVJdkpVUDhROEFQ?=
 =?utf-8?B?aTlqd0dtaU1mVmR5WDJkYkpzRXNhZEl1UUVwbUNaZ0o2c1dTMjZUaUliSnBH?=
 =?utf-8?B?Vmx2SXhReWowMU9aQjlhTUk2NjFudTFsMTRTWkNBZ2lhRGlrYXA3OUwwa01V?=
 =?utf-8?B?SkVDU0lnUDRxQnhIV1hpY0pXSmhqeVRScGxReldTYzI3d1VPRTJsd25iUzho?=
 =?utf-8?B?U0lScmVCbGN0bDQzS29VTFRRbUVEWW9WZ1M3bDhIdjhqa0tXb1g5SmRObkpQ?=
 =?utf-8?B?UUpIVjhHaUtjdWEvVUtmZzJlMFBSRmlIMSsvak50NU5wTTVPRFN1NlVzQXhs?=
 =?utf-8?B?V3RsN0dtUUNheEtXMXJETzRPYmpQZWpUQzlTSjZ2NUtUa2EwYTVCV3MzOVk4?=
 =?utf-8?B?b291QXhMbk43VHRobVlOUi9vUDBLcW91ckp6c29GeDczYWpiSjJWcmVsYzRF?=
 =?utf-8?B?YmtRQldHZWxFZXJVNHZ4YWo0ZktLWmowRkMvRm5GYis1ZktvNG4ydGlkRzhV?=
 =?utf-8?B?ZUJ0SlVVTncxbHpJNFhXeFZ4cHhmOTNocXFYTkpIU05JZWlFRmRvZz09?=
X-Exchange-RoutingPolicyChecked: WRVunA2Z8syiW6uS5KD8wwOtV3ZJyhBO2QYK5JsZM2lAcu5mmTMr6/cwItdpfAZSKpRyMpDOeVlRWVegURsIyOeI2vtv18uqi1WMAVXY5ArcC3Hr/msM8Dxqb2Hd4I8t183ZesfsBUSABP8qhRswSWX1TL8uaPhpe2ZJ61nRToiHWnbJPYnc/bsUuYdBoKGBeL8Mnzdh1WAR4b1DOVKhR5dwHTlwiJDj9226QBUI2H4qn4TZC33BGyIA313djgU/5ly3I3De5y7ZpuHMEm04/LkPa3GbFR/SBG3n6JfcHD82C9qxgold1ttmmzRICpTHthu1+PxHLZgBDhe2a9LKjw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b6dc737-aed8-46f8-1d9a-08df50bf63eb
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:58:25.6763 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wPsuy8hyhhxCSoylHmDpeqsvTmSRQdplJC0cZtYWqpgtekEdZRpqiP8Cr8R4NOAsPLWsXNA7ruQg6aYcI8PCM6KXkkKzJ0EWfA6UY01Fp1k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8579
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16/09/2026 9:01, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Filip Balluch <fballuch@redhat.com>
>> Sent: Tuesday, September 15, 2026 2:27 PM
>> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel,
>> Przemyslaw <przemyslaw.kitszel@intel.com>
>> Cc: andrew+netdev@lunn.ch; davem@davemloft.net; edumazet@google.com;
>> kuba@kernel.org; pabeni@redhat.com; intel-wired-lan@lists.osuosl.org;
>> netdev@vger.kernel.org; linux-kernel@vger.kernel.org; Filip Balluch
>> <fballuch@redhat.com>
>> Subject: [PATCH] e1000e: rename init/exit module functions to avoid
>> confusion with e1000
>>
>> The e1000e driver uses e1000_init_module and e1000_exit_module as its
>> module init/exit function names, which are identical to those used by
>> the older e1000 driver. Rename them to e1000e_init_module and
>> e1000e_exit_module to clearly distinguish e1000e from the legacy e1000
>> driver.
>>
>> Signed-off-by: Filip Balluch <fballuch@redhat.com>
>> ---
>>   drivers/net/ethernet/intel/e1000e/netdev.c | 16 ++++++++--------
>>   1 file changed, 8 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c
>> b/drivers/net/ethernet/intel/e1000e/netdev.c
>> index 844f31ab37ad..2a4cf75bce34 100644
>> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
>> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
>> @@ -8203,31 +8203,31 @@ static struct pci_driver e1000_driver = {  };
>>
>>   /**
>> - * e1000_init_module - Driver Registration Routine
>> + * e1000e_init_module - Driver Registration Routine
>>    *
>> - * e1000_init_module is the first routine called when the driver is
>> + * e1000e_init_module is the first routine called when the driver is
>>    * loaded. All it does is register with the PCI subsystem.
>>    **/
>> -static int __init e1000_init_module(void)
>> +static int __init e1000e_init_module(void)
>>   {
>>   	pr_info("Intel(R) PRO/1000 Network Driver\n");
>>   	pr_info("Copyright(c) 1999 - 2015 Intel Corporation.\n");
>>
>>   	return pci_register_driver(&e1000_driver);
>>   }
>> -module_init(e1000_init_module);
>> +module_init(e1000e_init_module);
>>
>>   /**
>> - * e1000_exit_module - Driver Exit Cleanup Routine
>> + * e1000e_exit_module - Driver Exit Cleanup Routine
>>    *
>> - * e1000_exit_module is called just before the driver is removed
>> + * e1000e_exit_module is called just before the driver is removed
>>    * from memory.
>>    **/
>> -static void __exit e1000_exit_module(void)
>> +static void __exit e1000e_exit_module(void)
>>   {
>>   	pci_unregister_driver(&e1000_driver);
>>   }
>> -module_exit(e1000_exit_module);
>> +module_exit(e1000e_exit_module);
>>
>>   MODULE_DESCRIPTION("Intel(R) PRO/1000 Network Driver");
>> MODULE_LICENSE("GPL v2");
>> --
>> 2.55.0
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
