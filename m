Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31E3606A329
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bZCoK4J1;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwpjhSg7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCB31406F5;
	Mon, 14 Dec 2026 14:41:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s3jxexM0qAqD; Mon, 14 Dec 2026 14:41:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE419406E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797259300;
	b=Nd2dyiuTV+X4ApSipuXPLmqLfrarGj5kK19swM+5nqvVXYXQy+uE45fnJZD7JkXLtgCH
	 XKHimFwoXKgzegjo27clr0zKV11U9kbuD/SzkvSG+SzrJcxHx5bdr3Yog37oarwyD3hOO
	 mMjCqBjGHHQ8JQTMptwl0OQmpMkQvSaQBoe+QZVLYwQDAzlqRN/mUJygZiviXGUX0cCMs
	 rW42GSptaS7UOcTznMQJYPVVkUXCp3qbsBrgn3Q50MmKMfQF3Frl+uZm3CV2hRx9FZ1FM
	 J/kKTbVOs5fP7EzV31FNGOg+VRBIOqSY6oe8QSgoTmihAXRMnCyanaREmOhLxSB0Olg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797259300;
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
	bh=FoZWXI3/IwiDbrStMWwb/trGWk0myb5AaboTzd3geso=;
	b=d6Ja2Ix9qOkU1bHRlqv23E9mWeMWaNKUfORw7XFrFfD1hpJ5vRHAXNhj0U1UoYmHi0vP
	 PrR5S/iEUj0+bdby0D3Cv2rd2f6cYq22fIe04Pr4Y6OzBg1/lAcAtfH3tD/l6aXuYyryG
	 +GXBxMzP3iJYGX4POLo4bCrzk2+XlGNLBTcKezlpgZh7HueCeotfGjDx6MAG/+8msZGXX
	 r22QVZNMlJDzgWlmxcp8OUa6Y3pZjNH1oA33Gmzx7v1gOvtyRqFHtHbHvPDlpJ+AqJdBh
	 iD5bOJkziNMozckGzm/jJo0nOUHGy1VTdQAJfCQv3uRy7pvG8U9jEYIIL4tYyLJuVmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797259300;
	bh=FoZWXI3/IwiDbrStMWwb/trGWk0myb5AaboTzd3geso=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bZCoK4J1xwyM8BDOQcuI7tAXa3b3UtPvzBMHxO2KoavJ9IYsbHna88MD2W24ScOpb
	 VN91vgurSsM2JJe1ypD+X/XngseyPDE+AuEPZuC+Ki//RVplsgq0ECLMgXQvPYorSb
	 Qdvez+stndK1s0aekbBpxerEOtWkQS5DQn2vbpmbT50NjerjjvZq6J1thdnZ8dz3rd
	 OvAy/3sVGn1ZR6TBYMNKC4woDqB6mlqeXGifRf1UttYcYsuofc5a6STP3EvhIgE9QV
	 dilQAr8a2v3C9eCNbP7C16xtIzHlBdb0FIeF1h4K4DaHVaZQECFR6WUN6MBjj6+eWn
	 /Yv0TGtEIrAYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE419406E3;
	Mon, 14 Dec 2026 14:41:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 749F2111
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:41:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 62F40400E2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:41:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NIff-zWlg1sS for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:41:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7AD42400AF
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.18;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=SwpjhSg7
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7AD42400AF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797259297; x=1828795297;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FoZWXI3/IwiDbrStMWwb/trGWk0myb5AaboTzd3geso=;
 b=SwpjhSg7UudkbD/c/DhD+k6PKU67blC1k4MfJHG/EkbfCPDiD97t4Y6j
 e3EkNRrv97E25Pr69Sbhgfm76YJjMFIrlU7VQi87nTjmdDkrbN8PbjECg
 ce56Gb9udi5IY9mXN1dX1p+Mcqb/+QMPer5JqysSmwU2ljjJ7Dio9yEvh
 ywc2Eejf5G79n0e5gpTmavolhMFUYo8MHkPhj/dY3G/yPY9F8wASFnSmW
 cMAP1p1EBI0zLfIapUMuQ/Kp+O5YyF6L7Ryygrx55w+9E8AEiMOjp+PDf
 2AETo0WspLx/2yzyjJ8nQdOoPpg13q0+2C8QGMZf5hpPm9bo7uBJFxeWM w==;
X-CSE-ConnectionGUID: QsSXtmurQOiQfJa8Sb1j0A==
X-CSE-MsgGUID: LOZ4/BiFQgGTJWYU1y6Z3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6306067"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6306067"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:41:36 -0800
X-CSE-ConnectionGUID: 4gmov9JnSsGKJKL7MDk9eg==
X-CSE-MsgGUID: l8dtbq7kQ+2L5IKq57rhXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16562036"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:41:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:41:35 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:41:35 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.27) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:41:34 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by CY8PR11MB7243.namprd11.prod.outlook.com (2603:10b6:930:96::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 14:41:21 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:41:21 +0000
Message-ID: <898b2c2d-b1f9-415b-85c0-a9ceccad587c@intel.com>
Date: Mon, 14 Dec 2026 15:37:11 +0100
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
 <95c1890b-51f1-435e-a373-e81c5d080f1f@intel.com>
 <axn9Y40ME6zUAApg@google.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <axn9Y40ME6zUAApg@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P250CA0026.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::9) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|CY8PR11MB7243:EE_
X-MS-Office365-Filtering-Correlation-Id: e16c9e8e-4e3c-4c11-d117-08df59f051f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|5023799004|11063799006|10063799003|261021133027099003|261021121427099003|261026140227099003|261022113327099003|261021130227099003|261022105027099003|261021135927099003|261022075727099003|261026121527099003|261026135527099003|261022115727099003|261021123027099003|18002099003|22082099003|261026130827099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: NpSb9A0ZE/cyL7phxb7+hM3ya60OLik5MwWJFMuQFKF3YagIDT9Jb+JUElRIls3RHYsqfXGYf6V2jNV3gEMfUM5kkIZggbNJrrszzGfQ6IO3mTrA7yqmZp7kc2AunBNcPmjHwckVRewOYmbGfyEXFllN4tRrQQSn4xppdoOkD8i3s7YDV3JKKJPjKE/S32bCteo2iClPEftz1wbvJxLgqTlmqwxyHz7SzBkW8QEjvbAhOOvCm7934B9gqVHQAKi4KHBqAGMygZVbcIHxobF0IrloJ2+VeCKcGDvWWzzU4J+0UkjywRzSvaSFO/9gepx8L+VcWI4knBPyTrzCm9cnnJF3rNL3CPTCg/E4iHZ4d0/1usXYZor5cNv7YchPCREqsPw9Sj+glv9sgMrwhdHLkkN2pXRiJoceLq7Nygz0dgkCp3eV5WHn6kZeeBvVZlxy4bdgQ604Fx9FRA60K1E3hTVjgpW4L8KDpT5NYLK3s5P9NoHx83w2yLY+V7pzBznimabavNXcA9WN+TvIwo+W8s3LcXnE1rguMDMxzw9tGYb8zS82sa7EGzJY0o95gXgWtC0R5k64v88YVbBFwZr7vlEwu+8ljhBRGuxD581nMMFWT7hjwD8TsAWfXus5WsQp7RS2snLdvQI8UmvSUKGpORJGmpwlTRbPr5scNFrkI9k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(5023799004)(11063799006)(10063799003)(261021133027099003)(261021121427099003)(261026140227099003)(261022113327099003)(261021130227099003)(261022105027099003)(261021135927099003)(261022075727099003)(261026121527099003)(261026135527099003)(261022115727099003)(261021123027099003)(18002099003)(22082099003)(261026130827099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YXVRMmhTdTdTZVZMVngvOUVUZ1dhUGY1VHV0dlVaRHpXdyswa3Y0a3RxaHk1?=
 =?utf-8?B?NkFjRU5iMzZjOUpSNjU2cmxPVjFkQ29yZUNUcExydnBuVUh4SkY2eVhQQVl3?=
 =?utf-8?B?Q01yUUYwcjRBRjd2L0d6akhJbFA4cDFlUGFGdnJETmRqNW92SWpPb2tsU3pS?=
 =?utf-8?B?YnpGdENNQUJvQkJtSzQxOEVzYUNwSWZ1dzVXNU5KUUprOUNsdG0wbmVjdmtj?=
 =?utf-8?B?VUgySU0yV1F6MEtycFFFVytONXZna1RMZGJBV3JTWGRrVy9TV1pmWEJ6Tnk4?=
 =?utf-8?B?UXQ1eGdhVysvby9tdnZrRWwvMThSTGdMaTJKK3lDS09xQWJpemhlWnNxSzIr?=
 =?utf-8?B?SW5yTHlFYjR6S1FvOHltaEhzcUVkTXpJQ2krbERUdDdpUW1lUHNUQmRmWmRQ?=
 =?utf-8?B?V2FGcHZGNlI1Q0FGNkhHVVE0Rkl1azZ5ZDBNeWpBZnRya3dJV045RU9DYmVI?=
 =?utf-8?B?RWp4RG1YaDhOSTIydi95RkVkaGM5RVV2VUFxVkpwbFJ1djdXcU1yUm1ORVZs?=
 =?utf-8?B?TzErWUtKMk1hSEJQaVJ3MUFGQnFFNlY0ZUdUTzlVWFRoZ05MVmh6Qm91eHdE?=
 =?utf-8?B?Ny9oai9jT1doS2g2eEIwVnJ2UlpsTjNVMU9DS2o5L1BhQVk4NVdHeEZEUXFy?=
 =?utf-8?B?MVRETS9ETzlqN20yV1ZuY05DSStBN3hTT1VMV2pJWG9OWDYraUxyVjRmSkhG?=
 =?utf-8?B?SWhzdTRHU2RZOE9RNlZoWDNacENFWjl1MFE3NTBLYU8vZjBjeWRuWUxTVDR0?=
 =?utf-8?B?by80eXpxV0llaTFubklBVm5VUmtHNE1OSDBkM3ZyQ0pyZjVKWERKMG5zM2lq?=
 =?utf-8?B?OWN2SzZwMHJRSnN2WjBSeFBtLzZpN2piTVJzNFhIdHBqOTZCbDZ5ZGgyd2N6?=
 =?utf-8?B?SWJGSUlUZ01zODZibUhPTzRYd2dOMVBCM1h2OXpSZTl3MGFaVVpyekxQQkFU?=
 =?utf-8?B?TnlWRyt2RmgzVnROQ01UZ2dRM3BhV1NkaWxaa1Y5N3ZkbWJHYnYyK1NyWld1?=
 =?utf-8?B?NzIxc2JpVlJWVnUyRTloUzc5NDlYcUpXTVhzRCtXWUhkV1RSQmlyT3VVT0Nh?=
 =?utf-8?B?YW95VEd5ZXNLNXhRNzhhaWt3SWJJdkF1blBkbDdlVnFHcG9VVGxsbzlRQnhN?=
 =?utf-8?B?d1JiL2pqeEVwVFZUUHF3a2pLUHREaTk3M0x3S044OThyZ1FEYStUOXg5bGhT?=
 =?utf-8?B?d0JKYnQyS3VTS3FFMHJNY0ZEcFVrckJqcURMQWxuc1lLN0xTUTBtVWR6RHp6?=
 =?utf-8?B?UU03UVZjdnRGYzF5bHJPcjk0bmJlYXpsakk5MWF5V3JVdFRVdkFMWGVVWTdJ?=
 =?utf-8?B?KzdCOGJQK0Vuc2xhS2lMUDRzMC8wVWFYRmlNWFVFS3pxbHVaNWtWaE16NE83?=
 =?utf-8?B?MHZmcW1LZ0pNNDdpUHlwdm9XWE5yU1F6eURPMGthTUg3SVVQQVFRdDFrbFJJ?=
 =?utf-8?B?emZEUGdRNzNpWFFzMXplRjJWejk2YitvMmpSTHcveWtHRjFaMjJTbXcyUTZh?=
 =?utf-8?B?bWcvdzlremkrSnRqVTBDQmFLc2FWcHUra1NURUp5L1FZOXEwRTYvOTJSdS9y?=
 =?utf-8?B?YjF0T1E0UGJ0VkpxMnVwbDZ1UW4ycldVWWFaRmswcEpNVW44dDVSNHBUVEtJ?=
 =?utf-8?B?akpiK3ltTGhJdE9JMFpKTENQMGxPTjNOOFEyUHZJcDlzVGdBcGtSV0VjVDEr?=
 =?utf-8?B?eHdMKytKVzlISk53NWFKdzNwUnFCaVhLRVYzeGxzYlgySnUwOWZDRDF5WnIr?=
 =?utf-8?B?Mm1ySVQyZnRJdmxBc3dmeDh0SDB3c2t4Uy9iQ3kxZXlHeXpwS2lEc2pTbGhD?=
 =?utf-8?B?d3BSMndFbGxGOEg5blZSK2kzNkNIekdRRFhCcDJjQ2RON0JJNWtSaTlST3lZ?=
 =?utf-8?B?Ny9IZEtTOW9HWGlpQTFqZnN6WHpsVlpmZGx3dHJmZVhINXBwZ01zRWJySnBH?=
 =?utf-8?B?ekdlc1pRRWx6Ykx3YnNvc0R2QWJmbmkxSHU2NVcyRzUwS3JYdDZsaHJnRFhj?=
 =?utf-8?B?U0o2elZUZHptUTdrbC9WNjZCU2MvN3pPMzhqb1RKM1N5SzZPT1ZXUndqQnpI?=
 =?utf-8?B?Vm1JQTcrejFiOEZjNWdoL0F3NVdFWmtQeE1ndWFvWGQ3aGdTUkpjVDJwTmhm?=
 =?utf-8?B?NVpjZnFrWlJTTDdLcWhoWjBrSFQrdVFaaWZsaXFuYjJmUlJDN2N4MFhGWnpm?=
 =?utf-8?B?eGNJSXVjL1Z2QU1rNVg0RHRSakM1TW1USWVyeHdQeDhlWnpSUVJMdUVFQkF1?=
 =?utf-8?B?eXoyQ1BIUHlvbTE3YW9XMlJWOFI4b1VIY3hySG16U1JzRW9sbjJCaUkyMVBk?=
 =?utf-8?B?YWhlUFZyZ1hvWkJ5anVrYit0bXRPUGtaaEdsbHYwUGxpN21XbWMyNUltYzF2?=
 =?utf-8?Q?tFxIuxO7kc1qPgyM=3D?=
X-Exchange-RoutingPolicyChecked: MRpM7hjmq7xCH0LiJxz7g1KYs4U/ySxOmeNLtkuvR512br3ENv+xVltXwbpcBw8cFtf2fcidWDvsT5RzBSRXxufTlPur+IfJ+PbPRq14joUtKNympVYXJ0BWA3gO7TZuiW1EwG7ST/ssOyfHj6FPaPKuyAuiPCxKgw/7+yEHbu0vn1mHlpOae9DLqKVwpwAaZ0k1d9W+NhnPOWWiTKLEZcORsRiEc+kOvoivZUHo0WKv9sd0G+Uzg2nPIZi7dEmKXRMo7L5qcd1OSZjUa7T+eE4Ovad0+MItjF7ts5bGlRXGsQMSzL3aAsB8pvdw2lcIt7x4Rvs+jI2a0Tftn+FChg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e16c9e8e-4e3c-4c11-d117-08df59f051f9
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:41:21.4456 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J6PDg4OI7cnyG5LB84qOaUDhEahC2yD/VZmapYYM/amWmrTu/jWkrQyqq8vu6sGXskfN9rBJ2WEErapAOXgCp3lGn1G8sKNih1Ebo9x70UY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7243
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Thu, 10 Dec 2026 10:24:55 +0900

> On Wed, 09 Dec 2026 17:38:43 +0100, Alexander Lobakin wrote:
>> From: Kuniyuki Iwashima <kuniyu@google.com>
>> Date: Mon,  7 Dec 2026 18:07:13 +0900

[...]

>> Does this particular issue (head page pinning) play sufficient role
>> in the overall picture or this could be postponed for now?
>>
>> If it's critical, another quick fix would be to use napi_alloc_skb() +
>> memcpy() in case of no XDP program, then you could recycle the header
>> buffer right after building an skb and it wouldn't be anyhow related
>> to it -- basically what your patch does, but without a separate array.
>>
> 
> Yes, it is critical.  With 100k flows sharing 4 header slots (1024B
> truesize each) per 4 KiB page in hdr_pp, a single stalled flow pins the
> entire 4 KiB page and its IOVA, and header pages alone can still exhaust
> the 32-bit IOVA window.

Ah I see. Since I almost don't work with sockets, I'm not deep into such
issues, thanks for the explanation!

> 
> Since this is urgent for us, I considered the quick fix too and picked
> the coherent array first to keep header ring IOVA smaller and avoid
> hdr_pp alloc/recycle.
> 
> Still, I'm happy to switch to napi_alloc_skb() + memcpy() + immediate
> recycle in libeth (which also cuts skb head truesize from 1024B to
> 512B and avoids duplicating the Rx path in idpf).

If this meets your perf requirements, doesn't regress the current
numbers a lot (although I remember that at least some time ago, my
colleagues noticed atomic contention on small PP fragments, so maybe
small napi_alloc_skb() + memcpy() s would be even faster), this would be
more optimal as a quick fix in idpf. Then we could investigate how we
can properly move coherent arrays for headers to the generic layer and
make it play with XDP!

[...]

>> This also looks like any driver can suffer from this? Is there any way
>> maybe to make this more generic?
> 
> Our internal NIC driver also migrated to page_pool around the same
> time and hit the exact same issue under DMA-FQ IOMMU.
> 
> Patches 3-4 are already generic in page_pool.  Doing the unmap tracking
> inside page_pool itself is tricky when pages are shared across multiple
> descriptors via page_pool_alloc_frag(), unless we stop splitting pages
> and inflate truesize.
> 
> I can move Patch 5's tracking/unmapping into libeth so both idpf and
> ice share it.  Does that sound good for v4?

You can leave it in idpf, I'll once again investigate a bit later how we
could make this more generic -- if we can. Otherwise, I might move this
to libeth later if/when we have such need or when I'll be doing another
round of libeth improvements.

> 
> Thanks !

Thanks,
Olek
