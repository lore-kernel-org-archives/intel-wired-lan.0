Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D46606A338
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FejG8+lv;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CJgWoLyx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1FFC404A2;
	Wed,  9 Dec 2026 15:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o9JryyhXQw-P; Wed,  9 Dec 2026 15:57:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1037640564
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796831849;
	b=jXwq4dayOHl2Scy2qfK/EBMMDe+8Y7G0fNxf8NK3l4vvxysibloyXCBM3epBcEaV2Obq
	 WZ09BkVYftO2ga62Nopi36yl8ZMU5jID9dTs/SKVL/avEdba9j03zZlltIukmb58Pwxda
	 SDk9swSn6dEh4ArZAoDRkwBJD0rFam0bqUU8WU8YhbJxYJeFoGWfPaSSAn+biGBrFD5k5
	 ZlazeFKuCiUFfuqGvHjlUFSWpSOxKeN5tDjyGAy+1ElYLrqsXjqrDbYIqDlF4k8681OaM
	 JuJzvMQDfdeMwzqaRmPUMvq0X5Y008vltiOknk6YUi6AvAzKpOFiwuttltr+0NWubAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831849;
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
	bh=RXzkPpRS6SwjYO1z8xt/Bgto+p9yF8NfvR0IeEw5sSA=;
	b=XE0Xu7W6dWxJNs80b62TEvTpHrN2HHMLWH7A/vsO1V5n7wCIOjeXX7hgzuV0GjiNsZbX
	 ps+3QVob0PTNGLXSmN6YT7h1xW35nNtWtEmkgtIE2lHZ0qJHO2TKJypXvVCp4EyZT5j0D
	 9jYLlaGlgmN7L3JcQ0FbD2pEH8aJSeeFRgRl67BcMP9ybyOTYRjEYJ4wrNCbl3ya6FDp6
	 LClpIYsxncN8oOya0U7JrVZrv0waltsmbNHNI5KEdevhj4UO6vZ33fdS4qbvcSp8bAN9t
	 FakL0KIUpPVlE1drkFse6TYVjbsJff4Z6pYHA/W8CJbrCEKe8tZNSCJA72NPG3dIq8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796831849;
	bh=RXzkPpRS6SwjYO1z8xt/Bgto+p9yF8NfvR0IeEw5sSA=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FejG8+lvqie6q+xvcHZuFZdvseBLMSQdT6e3r7XXC0LPvi9OQjKnBSrbcvdWVCMRN
	 zFNDll9uN6A2/nYr+GxqW7oVn/vLWHg9RRKyL1iYMpuhGAAkvsgaYyZ1W4z8ZcOIJF
	 U71C5JB+imm5ECo9AoYsP5EiODRRrLX2nC8nBc7lMGXqu+Kx1f/6qwGVrSFTPZ44xO
	 TG3krmaoR5WIo1Z4s6oYN68/srN9fLU1dJ8CRSOxObp4tG9CUZKPi3BIb+SAc7AWdX
	 7KGoUzThO7kF+ynqyPmoFLedFDqg6+wiORp6UhVdaSfo4a3tddPWY3JHA64aIQ8vQT
	 Th6Dmis00Y8bQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1037640564;
	Wed,  9 Dec 2026 15:57:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 817752FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:57:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7320140136
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sw46JRDcknEJ for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:57:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 40C1440134
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=CJgWoLyx
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 40C1440134
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796831847; x=1828367847;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=RXzkPpRS6SwjYO1z8xt/Bgto+p9yF8NfvR0IeEw5sSA=;
 b=CJgWoLyxC3kKiUZL9XPqrzEi+FXhFa55FBW3I9K6/2xgkisCeH7TY6ay
 FZPUxQhP3YrpTbAQBIbp4uJ8SUdqyacGLdzQnA4Dndwd+CaYLLRBR5YQA
 NsbEslwOzYGZum0415JmBmwef4pzfUaLC7JUy7Bf1ylymJIZx3lTmHnpC
 OfyA8xfHNM2uAMCW/lBiKX83NV0uUNv9JG6hJPZ5GfOEfcDt99rLpSUZv
 C8E5RNIVqCJBSNKvuoWXypeSJv73JLm1HDRn44UswSdNjN4C0IAeG8x/Y
 gCHwYXuCHccEwZ9yh6otvA0DMN2CEBW5D+39S8ntu67MVZyr+N/rKJfah A==;
X-CSE-ConnectionGUID: rzfR3bY9QrOX5pcZ5IabYQ==
X-CSE-MsgGUID: P1GGHbS5QwWfLbI6xY5gaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5831220"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5831220"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 07:57:22 -0800
X-CSE-ConnectionGUID: HesNcro4QLiYqFmhpIdV5g==
X-CSE-MsgGUID: MQDUCbW8S6igyCWyvZyVzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15109238"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 07:57:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:57:21 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 07:57:21 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.14) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:57:21 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by MW3PR11MB4603.namprd11.prod.outlook.com (2603:10b6:303:5e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:57:13 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:57:12 +0000
Message-ID: <4dfc3063-fd0d-452c-903c-7bc15ff62d61@intel.com>
Date: Wed, 9 Dec 2026 16:53:41 +0100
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
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261207025251.1774574-2-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1PEPF0000AE41.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6ac) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|MW3PR11MB4603:EE_
X-MS-Office365-Filtering-Correlation-Id: 6134ca50-6ade-4c2f-df11-08df560d16b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: RavZk/lFvQFxJ3eFYZ5SeWKjxihomr3m7YkgQh0VaMgbGEjfQemCPiQdFKU13VDvrO7j0yR75wTatBKAOvCYsyZhoeCBLjuBdOZ4LtnGbmYvz2A+OwVXhiRy+uAyW2YaIjzrITuqMRGcjRDRPv+dvbYIyN/ffJohrxBzijKs3nhLmdx714a45lSgLP/nA3LrJAp3tCIq2ydWb/02xGaA7ZvqJsLbovIqTuWCxewGrf9vyldbG6n/pg+WWUvpk11h6KwJ0c2uhEagY/UtIhDrvBnshmlZqaAqwir5g0wCv0hwCBknUyqGvnEyLwwIFKAXqmfMNoBhGYWGU+cBS5f1808Bh7jD9nL6LR8p1e/gbWxS//gRC/Uwtakl9uyOy91cKtZ1abwPAOVoznsFbPfFHoRlCKpI+iT0Xp1AqaTyyZ5VhYZdc/cMANUQ2vnYXhVrvx6cveWdKt6G4EM+ydmzohzYu4dtH5HZU1kmgEEto3wYfEPoTo7XwCVSuK+Vxmk1+n2osNg1YVggSDkV7WiZ3zKwkRkF/eAu+dNeQF0kbPOhvtvZ6C0HT6KKIVy7Lb3EljgC7Si6U0SgDhmwL3ob0o7SG05bkZ63JgWofM8h0TqPdVP80VgGbEB9Unw9jbOpCFealGz0Wb1AMzsdtqDHZ7VupO0xErBXSTfA5RP7ZF0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnpCSWhlU3ZrK29pY3Bma1I5ckx4QVhlWGQ5RGc5MVJlcFlrRlU4cVBCcXo1?=
 =?utf-8?B?YTRGeUNRLzdaWmNYMmhkU1J1UzgyQUVvS0Q2aEoxanM4cytZQXMwYTJ5NUM4?=
 =?utf-8?B?U2psaDVXcVJ3NUM3ZlZ5VHBOOFdwZ0xFQUxudklOSnNraFR2TGdNRk5CeG84?=
 =?utf-8?B?S3NQQTBJb2ZEdjFaTWNFMlpKOEowSkF1RUw2c1B5cTZ0bHl6R3hhd05FRFc2?=
 =?utf-8?B?dzc1K3J6cHBuTVpIRFBsQXh2MlFmVDRoaDR4U0N3V1NnTG8ybG5Ea2NqdHBa?=
 =?utf-8?B?SmxJbllRNlRNMlpMa1lIbHF1RnNMZHNHcUJ2QXZRZ0o4UlF6M3hhMGFsUllL?=
 =?utf-8?B?Wk9iN2RDalFZSFRaWDNZRHhnRkFlSUM2eTlmYmxnK0U3RkNkM2NYbFhlZmpp?=
 =?utf-8?B?UTBnQk5zcm53bndPMGVwNFJqanZaMXFQRVZDRVhMa0kvU0NweEFWZWJrUWxo?=
 =?utf-8?B?bUU5Zm9oOHBUTDdXdm9mS0Y1NjliS1BITytiazBVVm5kOFV4cDQrVlNGbnNl?=
 =?utf-8?B?Vm9GNDJDc0RYbVRxYzFsQlNUczZNNDlpK3VMd1JWRWVYaCtwNWcrTkhBa1pu?=
 =?utf-8?B?T1dTN0o5a3g3OFNGaHhzc3ZZdGNDOHppeXc4OEI2UDhIS2FvUThsRTlJMDZo?=
 =?utf-8?B?c21mdFZycEYxTWFWbTEvRHFRQ3UvMFBtRjBNeExzMkIyTWRZbTJIenNJcEZZ?=
 =?utf-8?B?NUFKSm1MYVRBRDZNNENJZ25rbkliZEROOVRlY05GYi81MXo4cCtkL0s0QlZR?=
 =?utf-8?B?bXA3dnlpRlVJc3FoTmRTZXVabEhiaVhnN3lXZnhXV1pnMzlhR0Jqd21Pckp1?=
 =?utf-8?B?UDJqd2d3bDlZZVN3YSs2emtFcWJzVzBBSFBwdGZZeEhXaWZ3cEM2cExSQUV0?=
 =?utf-8?B?MEh0OWNSeDJpUVpUd2c4QjQ4ZGNNMEtXaThkdjFsK2twcXk2YlI1ZVcvL0lQ?=
 =?utf-8?B?ZlFnbWJqVjZzcm01b1JkbXVsRXQzTUNMeVhlY3RiRHRla1ZBc1d1eFF3VXlU?=
 =?utf-8?B?RDVRYzRocTdnbjNOOHBGYzlUTHZUSStud1BnZDlDdng1Uk45Y1EwN0hYcGpt?=
 =?utf-8?B?dmlEY05rNzM1ZTc3LzJTdUo2cUQwNldXSEYvbHZ6d1hhd2JEa2M1Wjh0RktZ?=
 =?utf-8?B?WTNqZnZEK2tmRmVYNWlobi9yRGlOektNdUhUQlV2aFpYdElITlRqejJoMnl1?=
 =?utf-8?B?cFBLZVI1ZTR5UVZoczljRWlPYnNKTHN0TnU4WmswMWQ2UUVXQTNTbXRiTDBR?=
 =?utf-8?B?ZmlvZlkxaXRVSDBSQnB3MnQxc2J5OWVxRVJ6WE56SG9SZmtDcDdaUlRzdmUr?=
 =?utf-8?B?Y1BkRXVOa3k2eGE2RlFrTFlCbVB0UFhXV2RKWER4cDlUbmxSL1d2aEhiS3NW?=
 =?utf-8?B?TFhmckdVd1hLZFhQUjljR1R0NE92MjRIUmliQUhkMzBvcGdWTW5WdHVpT2Mx?=
 =?utf-8?B?VERlaDR0bzluZVorQUh6UWhBQ3JwSXJqTkVJUk8xK3VZY2t6bnR6OTJzVVNk?=
 =?utf-8?B?LzRaNnRaVUxFQ2xCZ0IwU3ArZnAyMXQ3bWZLUC83OWEvRFdFU0wzdmFWY21R?=
 =?utf-8?B?c2FNTzZrL1pybnpXdFdFUzV4OFltbHl0QTRDanNvMGJ6Mk03NWxMWGNHZzBW?=
 =?utf-8?B?aXV4TXAraXAxd0hSa2YyVHhhVkpxaE5YLzA2aWJYRmNidHdGTVQyRXhZTHl1?=
 =?utf-8?B?a1dOcW15SE1qTkVCajVubFhHNU1ObmpNTStaUzRObmJGNnhhMXFoSmQvMmlP?=
 =?utf-8?B?ZEx1ZU5oUk5ybEd1MmlYWVp5eXJxVkV3VWRQY1VRY0dnbDkrUU90eXFmaWdC?=
 =?utf-8?B?UVlRTXM5YThwMFVBMU40QU9ZVEhYOWM4emtoa0thZXBaNCs2bWZFcXJOTkdM?=
 =?utf-8?B?L2ZSdTRQbUg5TFdNZHVCUVdPN2dTSG5qamJyL0ZUUTVpc1BoUDJnVldJWGNR?=
 =?utf-8?B?dXppODQzbVZXT0ttYnpGRnJEZ0V1VTMrclk2bzZOWmNlaEdJcUtScFlSdHNL?=
 =?utf-8?B?ZjB0N05Jb1diRFZlNEJaTkw2d2g2dzhac0MwN0J2VTkwWFNTZW0vK2NjRmF5?=
 =?utf-8?B?dFdyZlBKMmhPUzF5ZnU3N0xCOEtBY3QzR1QwSGRIMkdYUlJhNmg3SHBIV0lj?=
 =?utf-8?B?SG9iUUI2dDAyeitIQ2E5YXJsQUYvRWNWR3F1V2Q3c24zUU13NWdkOFp1V3l4?=
 =?utf-8?B?VmtVUlB6REd0NXpFWUEvVjFGRnRhRlFCa1UwZWRCMzhtZWVLeDViSEl0bEUw?=
 =?utf-8?B?Z0NyUzJZQjQ5VTJQN0JTR0hhUHFIbmlsVC9WMlhWWUc0VldBTlA4UEFjL0J3?=
 =?utf-8?B?Z0IvR1FjMERBU3NBa2RMZEhRUGtPZnhPcTZMNVJ6OUhQaE5MQmRadWVvU3dX?=
 =?utf-8?Q?Lo5EFrB1Qz2xHZpo=3D?=
X-Exchange-RoutingPolicyChecked: VpD/JXBoxle/HFx6P5bJhNMDNd5s4l/Z823Kc7Ys8TLAMPCRYwVM9FLetQmaD65LmT+tajU6TzUo6XTh8rrmY4ywNbUpJkthI9eUIVdM45AljmeGwe6+EGY8tm/ZHJp+hSy4ufCmjlVMK3qLiy6EMZQYu1htBbf+Ldg3obO+bn9zch3OQWzsfslPUE6d+eswwm33yBgSP2Or4dyz89qtjAV6gId1e+DsRm7S6aK+fBPpob9emmG/A/+BJTSOy2X25NLpeFcGilglFXlfGhgorbKHgxkq3msJTcq3HME48MtmJvVA9N1BPdG/oT6+Y1xxapjMAWsfS5dt9kyRhjtjYw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6134ca50-6ade-4c2f-df11-08df560d16b8
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:57:12.8727 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HQP1nrllB4/Ch47FvT0TQry3DoWXINvPIUYlphxMsf8E7UC5gsNiRJk9plrToECUUM0XKIXOLK02TkWiEk5EPAO41Nju8ydWaeTCYyj7EYk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4603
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon,  7 Dec 2026 11:52:37 +0900

> When header split fails to separate the header (!hdr_len) and pkt_len
> is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.

But if both hdr_len and pkt_len are zero, then the HW wrote nothing to
the buffers? Is this possible?

> 
> idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
> immediately recycles the payload netmem.  Execution then continues
> to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
> calls libeth_rx_sync_for_cpu() and recycles the same netmem a
> second time.
> 
> Let's skip the header buffer overflow path when pkt_len is 0
> so empty descriptors are handled once by libeth_xdp_process_buff().
> 
> Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> ---
> v2: Avoid incrementing hsplit_buf_ovf when pkt_len is 0
> ---
>  drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> index e3a68b4e97d5..615e342a207e 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> @@ -3698,7 +3698,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
>  
>  		hdr = &rx_bufq->hdr_buf[buf_id];
>  
> -		if (unlikely(!hdr_len && !xdp->data)) {
> +		if (unlikely(!hdr_len && pkt_len && !xdp->data)) {

I think it's better to put the new check to the end.
!pkt_len here is way more rare than xdp->data, by putting pkt_len to the
middle you add this check for each non-head fragment. If pkt_len is the
last one, it will be checked only if the workaround is needed.
>  			hdr_len = idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
>  			/* If failed, drop both buffers by setting len to 0 */
>  			pkt_len -= hdr_len ? : pkt_len;

Thanks,
Olek
