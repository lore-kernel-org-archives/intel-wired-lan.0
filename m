Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CA2606A6A8
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CxxBuH1t;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2rEZJYl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFE3280D5A;
	Wed,  9 Dec 2026 16:43:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Ubhp36cvgHP; Wed,  9 Dec 2026 16:43:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE68680D66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834604;
	b=BuRxUu5Q9W7i0Vsd0SRoi2JKFZa3w9YLJ5YECpjOBXInnlse+amqS++80TGMh358gNXL
	 I2gcefrQVrPBHL4eARv7XmvOy2Gnua3MZwSGBaREIPZZZUUFlQ+4Tv06wc4aZmIasLNLE
	 T81gbvyjIjXqfg2mCwE7q5ZbTMRzT7YyuuQYXQUvrHiLmPj8veJOcl2y1LdWngVbU8j0B
	 LyJgtNtJIzRAfA2/ZOSLSMQ2dSSvvnQf/GbcWwmVEflYOJ8E1lTVNIR2VuXiQHCt+S8/T
	 q/7bJ9wazHVjj6y7WUgUo9h6Xyx/WLbdL/jMIn6sfp2bUzO8F4vMIRUHTU+DXaPVoPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=RWf/M+v67XqSGG+IcGFfqt9RA+4dQJsTkJt8nd448TE=;
	b=lCU7StEBbF0HZKubIQR8lc3wxU4/+N9EpaXiGtlImmrVPZmmU7L1WzSjK0CUQeJlfirB
	 KDXZynLikgQ22+Zks81/uwkx3qgDISCsoekKHxPiHYxor0JnzPfkucjpgE2rVz44px6md
	 WneTCUQufj0Xf7vyUzgIjNfsH9YNQDoFZBIXRR1Su/rOmy3bNmjlsHQ5B2fcjwt98MMNI
	 RchRzG7JakNn3Dm1Cs0kgRmjy/qI70k3d9M0X1KMGzhGq/hYVPpnK6AhhFqm39SW6wpx/
	 UQYrFp/RQLLc2h77VuwInuoz0kx3KnJJG3z34nXrqQOHPKHUTWHOC27Rcj4erK03yow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2rEZJYl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796834604;
	bh=RWf/M+v67XqSGG+IcGFfqt9RA+4dQJsTkJt8nd448TE=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CxxBuH1txqEZIN37Jmjpz4Be9Id8I34R8ZgIkTWj+SzxugqMbODIIGOR37ftoBsm9
	 Qak3RlKYn8X6ErY4ZspjO0hyNnn1V3cZql4phLhQOgmTS+8Y/0QPp8iIGfY34YHMl+
	 mPeNBJKUg0JiEPSaAhyeCBPpL0mO/VVFaKSPYB1b91qx/kkQT5aBKE3XVzSxcQCjE6
	 Mdo4FUGNqWZR903J88pxw2emjytNiGXrbey9KqnL/uSgUadbicb0zBaBCYYzI9FvRx
	 xUUcmTk/pbyXN1KYUEHyHOUfnwpQ68dvkLk5sGy3eXz+C0jYhKc+Cld7BWfnH7uogy
	 +waS0rridffEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE68680D66;
	Wed,  9 Dec 2026 16:43:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B4D0372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:43:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 718AA80E86
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:43:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id StOxCzBqrHYK for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 16:43:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A0A980D5A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.4
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 09 Dec 2026 16:43:22 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=G2rEZJYl
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.4;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A0A980D5A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796834603; x=1828370603;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8g89yoHpLjFx6Ud3NPmSQgj2Mu5UYTLtEStGI+X6Q/4=;
 b=G2rEZJYlNXyqZmbxm6qXFLtTkZlp1Qi8SWrSGTyDAvkl8mAK1W4cRqJQ
 JDvEbfz8mUlMLU8WAJCzirwB9IrXhDnOQfA3mf9xLavC+qTDy5RWmyPMu
 OzzhCq0Xzktmzb/javiT7XGxFi6cKRomOTkUIR0xxVuKBB1pENm/lCxUR
 j1Lhh7SXCvPoCtVc23q1c5/5ygVbZqPEkxe1XlZmBEweXxOZMEo5uJnHi
 Iq/IrCESEKTGGWfxlILRO6Ux5NJoz1e4PAupmxkerBjIjoGhhRJEKbUlf
 o3XCMGu/ca+REPaJgFkvkMRYVB7opNof9qBAWFizVq4sicfvwxZyeWH/P g==;
X-CSE-ConnectionGUID: fJIKZfOiRterzzJRJ8Sd0Q==
X-CSE-MsgGUID: IvcReK2FRBa6aNM+oc0Kgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="569919"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="569919"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 08:42:19 -0800
X-CSE-ConnectionGUID: VuGz7/PUQk+JlUyfJ90Q/A==
X-CSE-MsgGUID: 2zCvP+NOSyONcH5VrlfW3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198207"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 08:42:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:42:17 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 08:42:17 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.68) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:42:18 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by SJ5PPF0F15BC42D.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::80e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 16:42:15 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:42:15 +0000
Message-ID: <95c1890b-51f1-435e-a373-e81c5d080f1f@intel.com>
Date: Wed, 9 Dec 2026 17:38:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ
 IOMMU.
To: Kuniyuki Iwashima <kuniyu@google.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Brian Vazquez
 <brianvv@google.com>, David Decotigny <decot@google.com>, Li Li
 <boolli@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 <intel-wired-lan@lists.osuosl.org>
References: <20261207090747.2862150-1-kuniyu@google.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261207090747.2862150-1-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI5PEPF00000913.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::937) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|SJ5PPF0F15BC42D:EE_
X-MS-Office365-Filtering-Correlation-Id: 55ce3190-c94d-42d5-580b-08df5613617a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261026140227099003|56012099006|261028144727099003|261021123027099003|261026135527099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|10067099003|261022105027099003|261021130227099003|261026130827099003|261022115727099003|261022113327099003|261021135927099003|261021133027099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: 6J+AxBHBi/lrKg98jKSXbt8wEZnP2F4Zfbhg+8ryH8HiNo6auNZpU707dzmTPASIwwFIOsw66CUoE32pYCIbqb+9EJI8v02H73Eon7g7aTjas90tveTYvoW5Ib7lnr/gt0P4RTAQFO6PlzNHu/mp+0pwzcBsY7kiuTv+rddfGTN/Norf1VCYCSjql9lZpVkHpVg72hGQPuo/+4sIBPGTi3tTPYdUDehchFfFWfbzMgnk7YP4doBfNo9K4gsyhEomogWiw/f/dPbbOtrkYzPdH6VNE1XHf3+MRZNjVeWtyBzA2JIXGjAb9BiYg7UGwWrlXusqIAs4+RRhdWk7w429eD/Y2+Brzne8uqG7j0kWpeHqGSveuxSPX25xFJ4S/+9nAkrz8vuXdz5r7YyXobGUacATP5yOZwJevP80vyZmFumuCQIXca6cM2zwTC8JvwBRShvqyb7Dpk3ODJdtVnEMS4aWvxjc/DkgxcsWCIc7VSJioMMemY3xDk77ZrmmupVFPjwlvAtPXIHHiaBUSophETtpEjP4kOVRKEPK4tmJz1NfvFXzi9t1O8QgzyF5dQILByu0YbFzFbf4PXS3VKs9yw/f5SY37JT72kVvan4+n2dC3Tcxh727hQ8/6nQsQ41i
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261026140227099003)(56012099006)(261028144727099003)(261021123027099003)(261026135527099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(10067099003)(261022105027099003)(261021130227099003)(261026130827099003)(261022115727099003)(261022113327099003)(261021135927099003)(261021133027099003)(261009223027099003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWpoekhPRUNrT1A0UCtoUGF5VVMzOFN3cUNkWjQxNzllRU50cExQdUpwM1VC?=
 =?utf-8?B?V0JKWlhPOUJLamhRNlR0RDYxZHR6aFhLS0RHQm9DZ1BhVEtMUWJWTDR1dStM?=
 =?utf-8?B?RWRzNlJkaE9yR3o4TlFGWENxQUhuR05GdDI3bzZ4M2ZVUVhiL2VNWCtmKzNB?=
 =?utf-8?B?aUV0Wmh0YXk1U2lySE5CREUxOTJsZDFnaDMxMTBrcFFFcnErekxhNnRxWTZU?=
 =?utf-8?B?bEpUZTJ3dWJVc1Y5aGFSVzZyMHpmYTBSMkJtYk55RS91T2d6RVA3bmtiMUp5?=
 =?utf-8?B?QjFxeDBja2hQNGU2b25keGhkaFRiOGVxaksyclNhTWNRWUhhWmRqcGtwNXFS?=
 =?utf-8?B?Z0IzTS9NRGxoTXd1MVJiMmJrWGM0V0tMS05YUWxPR0pOQjU2c1NoVEZRa2NM?=
 =?utf-8?B?ekt1OUtKV2twU1JmTUZpMW9HTGxlcVZUYzc1WG0yVVc0Z21yVVhpSTV6bmFq?=
 =?utf-8?B?QWl2TVFrUFFGNU55TzJ4dkF5Zm85Z0srMk9mcWRnVW1Oakk1Y2JweFVSY2xC?=
 =?utf-8?B?R2gvMTFGZnZLUE5LcnVnQ1ZqKy9RdXdjckh4a0t4ZndxQVhlM0h2TjdweXVM?=
 =?utf-8?B?a2ozRGFqTDdIZEV3MlFyeUp1WGxIaUE3WjZ3SDNUa0U2Y09LdDRVOHJ1RklJ?=
 =?utf-8?B?c2VlblhES21IeGE4MFJEUnRGcm0vOWV6QmRBQjBsZXNNNmk2MGpVTkZUOTNu?=
 =?utf-8?B?Q1lVc2VENGo0N1lhV2FaVjJhSkVnZHIwaGs2MjVKTWRwcHNTcHNKUFJBd1pz?=
 =?utf-8?B?cDhVMytoMXR4UlRGM0VWNXBHbWM4UXlIYzB6TEdtNWYwZi9HRzREZHhGWHVR?=
 =?utf-8?B?eW9RZTQxelZCTEx3WXQ1ZVdmZ0R1c01IMEJmbFVIK09pejRvbTEyNjNxeDBU?=
 =?utf-8?B?bFBnNStLTWhOckNxaGJNWk9FS1R4cy9ZTUdBMTNwZkQwWlhFYytia2p5akhN?=
 =?utf-8?B?S0hkb1dnbk5mQU8vcTNlTmhwWis1MlpScFNtc3NBbEd3ZCsweDNZeS9xZmsv?=
 =?utf-8?B?dUV2NEE5T0orTERJU092MklFaFNyQ1ZIYzhnZDNocjI5WDhzdkQxbVNrbWlH?=
 =?utf-8?B?RERIQ00rSnJyUHU4aG5OWktGczRpelZ5Nzh2ZmFZWWRuTUJRQnc4SmNQSlJH?=
 =?utf-8?B?OGhzcytwbkYxNVdzb2ZXN2RGSTFzNzRoVkdDcGphZHVKR0F3MVpRZlNTR1FC?=
 =?utf-8?B?TTJxYXBNVXNqS2xGMnlHdklVckwyd0dHYUhoZHRiOWltZEhmcmo5amNsNkhR?=
 =?utf-8?B?S3ZMaUxWWWpFMlBoT2FYUDRBSmVrM2ZzeTd4cGJCelBLcmdNVEJ5V1E0TkU5?=
 =?utf-8?B?U0RKeDc5Tjh0Y3VidHZoay9mUUZnekpaZk45dzZRRlpheUpmQnhqUjduN1ZH?=
 =?utf-8?B?OVJWZXlONVVwTFQrUDFjQytaVmI3TUF0MUtnQzhkeGdKQXI1WElYd2Fsb25I?=
 =?utf-8?B?eGFjeXZPQU5icW5LeHRmMVpIUFFLVXdMdk1VbUxJM3dCakl0SFByK2g5aGlw?=
 =?utf-8?B?MWtQSDVucHVyMlFOdHFlQXFmRnljQXVuZlhXY3hMV3FBbzBjZVRjNUFESVkx?=
 =?utf-8?B?RHlmY1dKdXJJdEl6U0cvZXVFUmszbnZpejIxWktZV1R6VFMvdStCalhERmdC?=
 =?utf-8?B?a29wVnF6ZE0rTGE5VVY5bmtCam1DOXIwa251TXA2OXNJdkxNMkRjM3g5eGJC?=
 =?utf-8?B?dkgwTUVJa2NadlQzMmltcDFmWXFZMjJGaitTVHZzTHZKcjdTKzM0WEVlREsv?=
 =?utf-8?B?bFB1ai9hQVZjZHZ3MUJVUzlYYndDU1NhM2ZXbFQxSXB1dDBOQ3o3R3RTVjB6?=
 =?utf-8?B?TlMzcGx2Y090UVBCK29iVksvckgyZ1ZDejIxSFlpWVRJS3puU3BvUE9SSENV?=
 =?utf-8?B?QU9ySEFRUnpGVkhlYjltWDBIc2tQYXE5WGZlRkEyWllhdWt4VGpPR1RIME5k?=
 =?utf-8?B?b0tnNjZHSmNEVHdSZUgxZFl4bE82SGx6Q2lOeVFYd0Y1QlhoOVpQdVlWaHFr?=
 =?utf-8?B?M0QxWXFNbmZ5eTFTcGQ5U20vVDhvZk8yTVBWR2FxNktiWjFCME5pK1dJUnox?=
 =?utf-8?B?S1JXMU83QXluVVhxSTA4Wkg2MGE2YlFWVnhaYUVaTFlibnNacFFqTE5tQnRX?=
 =?utf-8?B?Y3BWVG56WktTazVRc1NkOGJSRVE0cThyRXVObWRPNVBaakVWajF1cDM0WVpk?=
 =?utf-8?B?bi93YlZ0aUR4RW9XQzVGM2pRdVBDYk01VTVDc1BTRTdkdzV3YXJsSjFTSTJa?=
 =?utf-8?B?YlhFZXVEZWNTZlRHSXBnNmRsOFVoVTl3RmVPZUlndEhRRVBYdWtPRktVc2Nr?=
 =?utf-8?B?RjVGanVrUGxBRTFSL1lmaUNIVjBsR3YvZUJMdTJRVUlIWHBkdmVGVElDeGFk?=
 =?utf-8?Q?JYfFplysizcSj/7Y=3D?=
X-Exchange-RoutingPolicyChecked: XjlMrWAfc+BO0JSXipu1vkENHIQ0OaiJ63Bd6CBOJhChg9pWqaFpub3IdhMDVbxq5EUhefFLMvm+HDPb67vem3TfKXCA27i4LFD8sfb0i95tQxBXC56kW9eF1fbdCJRb43HlTO7hb2m+E3m59B4BhcOtW250VmPyoWOjZ2/wBQk7E2ZeCGQZVH1BtGXdAcA2VWtT4MYzMRQqr9eMbOfJWKhlfFrjDR5lzXlbjcf6yYcCtDQItOyAp7q92s753HvLHGLQe3MAuQ1tD+1ZbsZ6db0ILNKOMsDF+YV+OZHb+dJUrhOgcX85YcGI/mZuj/vuTI3OB3kU1R78QH27XSbvLw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 55ce3190-c94d-42d5-580b-08df5613617a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:42:15.2767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vQQTsgJWT0aeMohl1ZaJ3GCYIGTPzZ0f7jgbf4RLGP+4s+UnA7fpEJNJUoBIcaDoIkUm2wqI437j9jhLn/ofZ4++KGj1vkdVA5i+TAdKVKE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0F15BC42D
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon,  7 Dec 2026 18:07:13 +0900

> Under an IOMMU DMA-FQ domain, page_pool keeps Rx pages DMA-mapped
> until they are returned to the pool.
> 
> With many concurrent TCP flows, packets waiting in receive and
> out-of-order queues during retransmissions pin thousands to
> millions of payload pages in sockets, exhausting the 32-bit IOVA
> space and causing alloc_iova() contention and Rx drops.
> 
> When running tcp_stream with 100000 flows,
> 
>   # tcp_stream -6 --suicide-length=2000 --min-rto=5 --num-threads=256 \
>     --test-length=30 --num-flows=100000 --num-ports=20 -B 65536
> 
> on the server side, Rx payload pages pinned in socket queues saturate
> the 32-bit IOVA window, causing every subsequent DMA mapping (including
> Tx in idpf_tx_splitq_frame()) to contend on alloc_iova(), and perf
> shows heavy contention with 13.8M dropped packets:
> 
>     21.62%  switchto-defaul  [kernel.kallsyms]   [k] queued_spin_lock_slowpath
>             |
>             ---queued_spin_lock_slowpath
>                _raw_spin_lock_irqsave
>                alloc_iova
>                alloc_iova_fast
>                iommu_dma_alloc_iova
>                __iommu_dma_map
>                __iommu_dma_map_phys
>                iommu_dma_map_phys
>                dma_map_phys
>                idpf_tx_splitq_frame
>                dev_hard_start_xmit
>                sch_direct_xmit
>                __qdisc_run
> 
>   # ethtool -S eth1 | grep -E 'ingress_drop3|rx-hsplit'
>      rx-hsplit: 92006
>      rx-hsplit_hbo: 393
>      ingress_drop3.packets: 488310980   # before neper
>      ingress_drop3.bytes: 1989178010650
> 
>      rx-hsplit: 27779097
>      rx-hsplit_hbo: 611
>      ingress_drop3.packets: 502138587   # after neper
>      ingress_drop3.bytes: 2046991419840
> 
>   # dmesg
>   [ 1291.279869] idpf 0000:01:00.0: Using 56-bit DMA addresses
> 
> On the client side, we can see many retransmissions, and the
> throughput is 161 Gbps w/ 200G NIC.
> 
>   remote_throughput=161031856462
> 
>   TcpInSegs                       19235891           0.0
>   TcpOutSegs                      225122216          0.0
>   TcpRetransSegs                  20767366           0.0
> 
> This series fixes the issue by using a coherent DMA buffer for
> fixed-size Rx headers and allowing page_pool pages to be unmapped
> early in idpf once active DMA mappings exceed a per-queue threshold:
> 
> Patch 1 refactors idpf_rx_post_buf_desc() to reuse
> idpf_rx_update_bufq_desc() ahead of the DMA changes.
> 
> Patch 2 allocates a coherent DMA buffer array per buffer queue
> for Rx header split when an IOMMU DMA domain is active on a
> DMA-coherent device without XDP, copying headers into napi_alloc_skb()
> to avoid header page pinning and per-packet IOMMU mapping churn.

I wanted to introduce a coherent buffer array in libeth. The problem
is that this actually doesn't play with XDP and as you can see, this
involves a lot of branches.
I wouldn't really limit this to one driver as ice also has header split
and uses libeth, also mlx5 uses the same approach with a coherent array
for headers.

I can't currently say right away how to make this work with XDP as it
relies on mem_type which must be the same for the entire
xdp_buff/xdp_frame, both the header and the frags. Maybe we could
introduce a new flag which would indicate the header of this
buff/frame is from a coherent pool and should not be freed?

OR

you can make a new Page Pool "memory provider" which will allocate
a coherent array right away, presplit it, and use PP cache all the
time without allocating/freeing/mapping/unmapping anything. Drivers
could opt-in using a page_pool_params flag or so. This would be even
more universal as you wouldn't have to mess with anything else --
xdp_buff/xdp_frame can mix buffers from different pools (not sure
about providers stuff) and libeth would also work right away (and
it has a separate function to create a page_pool for headers, so you
could opt-in there).

I don't currently have much time to play with this unfortunately,
but if you'd like to, that would be nice.

Does this particular issue (head page pinning) play sufficient role
in the overall picture or this could be postponed for now?

If it's critical, another quick fix would be to use napi_alloc_skb() +
memcpy() in case of no XDP program, then you could recycle the header
buffer right after building an skb and it wouldn't be anyhow related
to it -- basically what your patch does, but without a separate array.

> 
> Patches 3-4 annotate concurrent accesses around pp_magic and add
> opt-in page_pool early DMA unmapping (page_pool_enable_dma_unmap(),
> page_pool_dma_mapped_pages(), and page_pool_dma_unmap_netmem()).
> 
> Patch 5 enables early DMA unmapping for idpf Rx payload queues
> without XDP on DMA-coherent devices under IOMMU_DOMAIN_DMA_FQ.
> Normal page_pool DMA caching is kept while active mappings remain
> at or below a per-queue threshold (splitting a 2G IOVA budget
> across all vports), and pages above the threshold are unmapped once
> their descriptors complete.

This also looks like any driver can suffer from this? Is there any way
maybe to make this more generic?

> 
> With this series on the same 100k-flow workload, server-side Rx
> drops fall from 13.8M to ~460K (steady state), client retransmissions
> drop by ~8x (from 20.8M to ~2.5M), throughput recovers from 161 Gbps
> to 177 Gbps mean with zero 56-bit DMA fallback, and single-flow
> same-CPU tcp_stream (1 queue) shows no regression (97.35 Gbps vs
> 97.35 Gbps baseline, compared to 68.49 Gbps / -29.6% with v1).
> 
> Note: Two pre-existing Rx header split overflow fixes (in
> idpf_rx_hsplit_wa() and idpf_rx_rsc()) are sent separately to
> iwl-net:
> 
>   https://lore.kernel.org/intel-wired-lan/20261207025251.1774574-1-kuniyu@google.com/
> 
> 
> Changes:
>   v3:
>     * Patch 2
>       * Clear HSPLIT_COHERENT on bufq and rxq when releasing queues
>     * Patch 4
>       * Add ____cacheline_aligned_in_smp to dma_unmap_cnt
>       * Order dma_unmap_cnt before pool teardown with smp_mb__after_atomic()
>         and atomic_read_acquire()
>       * Return an error code from page_pool_enable_dma_unmap()
>     * Patch 5
>       * Estimate num_bufqs from the current vport and num_alloc_vports
>         instead of iterating adapter->vports
>       * Skip early DMA unmapping on untrusted PCI devices
>       * Check return value of page_pool_enable_dma_unmap()
> 
>   v2: https://lore.kernel.org/intel-wired-lan/20261205125237.2290932-1-kuniyu@google.com/
>     * Replace v1's unconditional DMA unmapping (page_pool
>       dma_sync_for_cpu and libeth fq.no_dma_map patches, which
>       regressed single-flow throughput by ~30%) with opt-in
>       page_pool early DMA unmapping (patches 3-4) and
>       threshold-based unmapping in idpf (patch 5)
>     * Coalesce contiguous payload frags and count dropped EOP
>       frames against NAPI budget in idpf_rx_splitq_clean_skb()
>       (patch 2)
> 
>   v1: https://lore.kernel.org/intel-wired-lan/20261202065737.207610-1-kuniyu@google.com/
> 
> 
> Kuniyuki Iwashima (5):
>   idpf: Reuse idpf_rx_update_bufq_desc() in idpf_rx_post_buf_desc().
>   idpf: Use coherent DMA buffer for Rx header split without XDP.
>   netmem: Annotate data-races around pp_magic.
>   page_pool: Allow drivers to unmap DMA before returning pages.
>   idpf: Unmap Rx payload pages above mapped threshold under DMA-FQ
>     IOMMU.
> 
>  drivers/net/ethernet/intel/idpf/idpf_txrx.c | 579 +++++++++++++++++---
>  drivers/net/ethernet/intel/idpf/idpf_txrx.h |  29 +-
>  include/linux/mm.h                          |   4 +-
>  include/net/page_pool/helpers.h             |  26 +
>  include/net/page_pool/types.h               |  16 +
>  net/core/netmem_priv.h                      |   8 +-
>  net/core/page_pool.c                        | 124 ++++-
>  7 files changed, 676 insertions(+), 110 deletions(-)

Thanks,
Olek
