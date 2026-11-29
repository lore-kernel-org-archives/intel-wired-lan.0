Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2766D606A325
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 10:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yBn+3gy4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WukgnWJj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF90F605FD;
	Sun, 29 Nov 2026 10:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yRvxNPncCGpH; Sun, 29 Nov 2026 10:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 49AE260604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795947041;
	b=TG4u1VUnk1Fy7WSm0hRJwL5S3pBksEtJeBHqC6VVIIxs8qwgl8KTYjO560yr6AYB9PUd
	 Xcw1zCK+kpJEmZwbTHPNWtFYuIOnc3IZ18suqLF1XZOeNFC/hB0zLd6D03CNQ4tXWsefN
	 Jvm+6nis4ccvG0fRI5BqyvJwi6CSURnLi4xq9QoRLSlrcaO+wtfeHSBMXIn9VO1HQtEjo
	 Y3aBWC8TTY4JjHohZi/LtV/EiY+IAj8zx4Kz/LnixkDvUi0pscimypjAzgo63qt3Lo4xc
	 2oTU1Tr2ZiFV8cEunAdKim6NLZjabsYTbKMl+oWa5i9WSG92ldHtPRsVdezFiISwUlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795947041;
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
	bh=0Ck2l4ZgIuYNryZiAYzQsXWqMzQhnAU6laQKHs3KKVI=;
	b=dODePS++VmDaKnwqM3zLqou9ZoM+wsZElpJzKUEdRMHNeqX084JZu6ODcoZZj045ovpF
	 kMG1NZqd/QcJLV3uNSeN35xMsMUVi+kWqilvzOl4L1+JFb8Wp2VEn8dapuADPudc3hWRk
	 zviCgL7vLUQQvc0pQzxwo4d270MZRor9zVCM2pPTh+DIMA3Zr+TSO63OrK1+/41e9vORM
	 UjmsaoElXzy72h8emp6sXMR/Sp73kn0NOwU6ymyrXS3xoPvwi/8R2lh8dJk9LqmR3QTjT
	 7wWnCvNIUWPuKKK2rz3P933JpPGlArrwaQxjS/IWqBcZ8SN/FW/YTtHZnu/0oQ/Wspg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WukgnWJj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795947041;
	bh=0Ck2l4ZgIuYNryZiAYzQsXWqMzQhnAU6laQKHs3KKVI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yBn+3gy46yYe+jlFdDODriv+IMN5EPmazFcbKNnYZruBN1JZH31zvEMPPX+sEmL1I
	 nTyXkxz6l9MkKgAyj1ak551RayA/TJ9s8guvqmyPCK49rRHR8nrQx5VQE1iPgjYox+
	 qig/ydWZik/JGHMc0QhZaFjVQftK0uj0xU9RIFfLoGTUkerSukvclFYB/EywgkOosS
	 F2PaIs3+PlX5msiZlzOWJgQJ6Zm2JIgmPm9WRlaMNxwP35cMqMYRMuE46ugsJF1x5K
	 BXmuGm/i/WJt4/9r9ff+OsT8Zxi6ZjlAWSAYGriqU8pY2S9b0irQvKndIovkHO2LI3
	 2HYHvbBa/0K4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49AE260604;
	Sun, 29 Nov 2026 10:10:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 149A99C7
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 10:10:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 064A660604
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 10:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hUEDZvw2RL7z for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 10:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0410A605FD
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=michalx.cohen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=WukgnWJj
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0410A605FD
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 10:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795947038; x=1827483038;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wsCChQZfQir8RsPSvZjNKS9jhs5+blru3wJ8nFIPuxs=;
 b=WukgnWJjZzYNGxurFwuUEfQWM/1t5U7f/aHCNAexWdOdbBJxqSpx+8MB
 /6bvR+EVS+tYI5rXGJfM8ZANNoXitSpgh0+O5mQrraTWfHSpTE90x8rRA
 GqtPm6viy4JG33ygLejsfo3UN5ZsVO5nTRRsggfHw9KKcaveCc7YSkVHJ
 fgyi3Pv6qswPFhaT1UKbnFkf248FpuQ1B92o7wEqN+ODwv/yLnR5lbwHq
 5hWNfT9qan4426xc3yzlH0FBsN2nmb8o8pc2EqYM985DwWG5emLfs36Mg
 5ru+i+0SkovQF33jsibAzd9yxmHkTqjJMPA5gxMA3zHPasFTdM3ASwBDv w==;
X-CSE-ConnectionGUID: 0eRXHzxnRI+9wbTH1ECC7w==
X-CSE-MsgGUID: A66I7V+aSASMVXMHadpxSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4677822"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4677822"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 02:10:36 -0800
X-CSE-ConnectionGUID: 7mGmMN3DStWPJP4GsWL70w==
X-CSE-MsgGUID: 45iKZo4bTOWcieJzmWpDxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; d="scan'208";a="12863729"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 02:10:36 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 02:10:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 02:10:35 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.33) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 02:10:35 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB5520.namprd11.prod.outlook.com (2603:10b6:5:39f::20)
 by MW3PR11MB4683.namprd11.prod.outlook.com (2603:10b6:303:5c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 10:10:32 +0000
Received: from DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1]) by DM4PR11MB5520.namprd11.prod.outlook.com
 ([fe80::75b2:c8b1:10eb:2ed1%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 10:10:32 +0000
Message-ID: <739777e3-8eb3-435d-82aa-a5f49743da38@intel.com>
Date: Sun, 29 Nov 2026 12:10:17 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2 1/2] igc: don't disable ASPM L1.2 from
 __igc_resume()
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, =?UTF-8?Q?Daniel_Via=C3=B1o?=
 <danividanivi@gmail.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <bhelgaas@google.com>, <linux-pci@vger.kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <linux-kernel@vger.kernel.org>
References: <20261111093035.513635-1-danividanivi@gmail.com>
 <20261111093035.513635-2-danividanivi@gmail.com>
 <3216f9d6-a07c-4af3-a2f8-1bdb43be3d3b@intel.com>
Content-Language: en-US
From: "Cohen, MichalX" <michalx.cohen@intel.com>
Organization: Intel Corporation
In-Reply-To: <3216f9d6-a07c-4af3-a2f8-1bdb43be3d3b@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
 To DM4PR11MB5520.namprd11.prod.outlook.com
 (2603:10b6:5:39f::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB5520:EE_|MW3PR11MB4683:EE_
X-MS-Office365-Filtering-Correlation-Id: 9749abc4-32fe-410d-49ed-08df4e01005e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: Kfm+qX2pX9y0G5Jj7nLKgyV5hzCeJxtUFlJBllzVOyp9oAG90Sjva5cKVuRCX0gZfWqPYBDRA+pkqrb0N7l/PA6riafRxL5nxuzaR0ysP3Db5/BBZtIRRcKthf7fRIsHbqLWVKRA3GXtSGDbZkzA+P192ok2xgfd1SggKkC+nHwskaC0TX0HoehlP06Iu51MuDHR4GuZcPIyr88rkEZACrLJMoJAIflHX18UmP1gP2xJCuRVR3r7XJMvF7BB3nlX8eZsiRJxh/1T59E72VfYWk2W4TGzF5xNDW/SjpTXFM1dzCyHfzOadRo8HL9W/TCAG3+Pny4f0RJyXpXV00hVlmqPabnGh79sWn807Zurr8boIl7qZQ0YlUZt11SLZ3J8zYTQDiTUdbwQwkeaicBfwK43XFHVTIcUg7t3QaUXGNzWd3dWUYzXan8zHU9nkty4/4Mtmi6QpfpfqCzaVlUxtbbGKqn4bdFiYb0btajGhv3ZhZE6876h8oPEk3DXePHJ21FWPFSTpDjkFuvGvhjISw9KeHMEJX9R0TqEi3PVxBhzmEAoUOGR4j5uo3YuAYiuPuM4lagVttGwv9eJur649kOPVgGlGFobNaCIdTcmPCCePo4CQLLVlcImbrvalCGlP7cA3GAzLk27+AXf8ATivDyfjo3+sprzH0g/LhpY5AY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5520.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUVuSUJyS01PU25xcVY0UzhvL01MNzVoYVQ4TFNsZ0gxUmZKa0twMkZhb1Uw?=
 =?utf-8?B?T1NNem92NENZQjBHbndoQ0Yva01GdGhiZWFXZ2tlMGFvR2syUkFUYWJNWUR3?=
 =?utf-8?B?ejZPK0hocFpzWjUvYUVPOFlXSG51YlRwN2tnUERuVWlqcjNFUGFTbUZNdDBv?=
 =?utf-8?B?SnlxRnFKcWk1dTNFazVxSUVhT0RWM3FVa3p5aVVhUi9HMWs2QlVKbWhjekRD?=
 =?utf-8?B?eFlZZjBLOEZicTFPTXBKSHlBRnFZbWhUSjRLeVJDajNSc3RxQkdIeCtlclcw?=
 =?utf-8?B?cmlVd3c1M2lrNVl6VXFNMytLVzM1cDFpN2p4YlF2UHFuQytrRnFRd21TeXhh?=
 =?utf-8?B?TXlRaWkrZkxnbHJaVU0veVBkbFZlUmQ0UEFWaEhrcVdKSWZvejI5WXMzSmtY?=
 =?utf-8?B?QWlzVkZodWd0NXVVb09VTmhpSWRpSUIvM2dPaUEzMkRPYVB5ZVlVWmhoUzRj?=
 =?utf-8?B?RWxZQVdGTDZ3TWcrdTBNbllDRWh0Nkg2Z2RRNmRmaDk5YTlTLzkzdzgwU3hy?=
 =?utf-8?B?T04wR0g0bG5VM2c1UW5rSGxzWVhKbXpqZHRhY1ZpVUVKUGRDL1FLeE9kT3dq?=
 =?utf-8?B?K1dDVGFXbGhIRTdPVFZ0Mm02aGRhRWJpVkp2RHNLVFdabkpFRU1DNHhOODBk?=
 =?utf-8?B?K3ZDUFJmWGNOVDRxVTJpcnE3UHhNdjc3ZldzazJhUVNlUUhxNENVbE1nOEFk?=
 =?utf-8?B?RGh2TkgyR0RBMkRBdzgrZXArNGFFSjVYWCtXdmkwUjR6R2xxWEd2RlVMSnFq?=
 =?utf-8?B?Z3FMWXdUai9QcmdSd2FueCtYblBSUUh4UmdGai9GMW5uOFZWV0JXYkJsZ1BH?=
 =?utf-8?B?alFaa0ZsdWNIbHJmYldnMUFuUzZHK0hzMFp6Z0xRQkxxcEhJZGVCYlZLT0hR?=
 =?utf-8?B?UE5YTk5qcnBmdjZ3dHovcVZ2eWFJbkgxQ1M0VWJoTGpOTnlnYUxyMU5LS0F3?=
 =?utf-8?B?YUxRUTM0eWpmUmFyLzk2ZXVqRklhQzlnTzk1RHNxaXFkYjU5UTlGTDhuTjky?=
 =?utf-8?B?ZnAxV2VDZTllK0dwbnp4SFBwZ3d2cm9pMldJVlVNLzBpNTE5RVJrSDhiL20v?=
 =?utf-8?B?Nm9pRUViajdPME56Z045Lyt5d0s4WXpxeTlwc1BpRmFIRndmUGUrb1cxbk9x?=
 =?utf-8?B?S3FsMEcvWkcrVkJTUksvT0VNaC9TMFlmYzg5NnJiWURQbHZsdHZjZVlFQW5C?=
 =?utf-8?B?RkYybzRmbW9WbWZZVFh1aWFaOHcyZHlKWWxFUDVTTlpqdmhSbVNYbVc3MzBO?=
 =?utf-8?B?RHFQT2xGTjRvUWdueHUvSXVGbXVVWnIwR1cxeERlV1BTbUUvblQ5elRhcmNN?=
 =?utf-8?B?WEJZbW91UldxM3B1aWM4QkIwRHdmckZXWDZ3WGZ6ZGhWc1d1VHl2WE1XUjFH?=
 =?utf-8?B?SVNENU5XZDBMWFY5VWFzMExKSThGd3RBMUFtSktZSkp3WHhSQUl6cDBVNnBK?=
 =?utf-8?B?KzVscHRneCtDQ21ZMS9SdjFJVGhwbzFpTDVUNlZ6cVN3eVVLV0I2Wi9NTXNB?=
 =?utf-8?B?MjhTV25UNWZSbjlyUmR0ZlpJa0hMYXlQbVB2azNUcDBsSUV3R1BiazVlU1Ny?=
 =?utf-8?B?N2k3T3VDS3VPb0ZUZ091VlpITEcyb2pUVnYralB0NlFUNjczY25rMzg1SG1x?=
 =?utf-8?B?UmwrV09yaWIraG9jaCtFanE3ajM1M2NScHBoZnFFTmZqYmhsNTJMd1BuSldG?=
 =?utf-8?B?ZTcwdUk5cVVMUG5iS3JmVFdKY2VhaXVlQmh0M3gwUDNNUU1lVmJWV1hOSUtz?=
 =?utf-8?B?R3EyU1o1WUpKWDJGQmxCSHlqZW1YOVduNkFoVU1wME95ZFJYcmhwY1BvaHlV?=
 =?utf-8?B?Y2NTU0dLWVM2RE5MbUVxMC96ajBmdWxSNTBKTzRmMDNUUDBjV0wwY2hBdTNo?=
 =?utf-8?B?UkFKYWRNNjRtMmoyTzlsd3l6dUFJbENycU9zVFh5Q1l2V1lhSmlXSkQvVHoz?=
 =?utf-8?B?ZDhMRm5CdlVrQVJzUksrdEQzMHBUQ2lMaTB2MXBSaUVqQTRLckwwRVB5ejVL?=
 =?utf-8?B?azJqM0RkRitVUEVQT1RUaDRNZUlGWjhyRG43VlNPa3lzMjN3Q1JXNmZ6Qjc0?=
 =?utf-8?B?eXpDcDAzejN4M3FNMW4zeEpsRkpWNk5WWDNRMjVkczduYTJGNlNPVlJyakRr?=
 =?utf-8?B?c3NoYnA3KzFieGpTM0xGZ0laSjE2ajAwaE95dm02UURqQUVDSU1udTZna3h1?=
 =?utf-8?B?NW9vOCthbjYxYnFBaURXU0hyVVdCdko4Rkx3d2FmZDc5RDdGZFFmSm5MWTNM?=
 =?utf-8?B?Y3BWd2NIOERzNDNNZDJ6NU9JcDQrMXNMSVVldFVqVEltdXRkcDNTajIwYjVn?=
 =?utf-8?B?ZDZ6czU4QTdCYkxXTkgzZ3lSeE5HY2VVa3MxUGVxZnJZSmM1czZEUT09?=
X-Exchange-RoutingPolicyChecked: kzvn24g6QQ6d/zc8fExKXxcM7EfOpZsDxElNIzlSSCqIFhTATkAAAJW+MOM/p8nN85yIUdMa5ysmymcfq72MyljO6FMb/y8EGlEBDE461+puJmmnjI4V3WCc1qqfB/+ibsWKdvs6mI/eSTf4RWcON9yvdBxgfZMruxjwLhgxyDYxuZpzaKIv49eqL0VdZ7xzvsH7TGH4ootfa+3cpRvOw/hgAI2L3GoVErEJlz9hgete75dcUxhNbCCIODfJJRVZU4fCT5v5DWSflzzdJ7oiGEqlxYflimmm5Yyj9yXNlLEst/cGRT4aPtM2aWugsCrJwJ4rjF7cy79+ei8vGNb5kg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9749abc4-32fe-410d-49ed-08df4e01005e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5520.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 10:10:32.1903 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iexzbpqfaVxtu3P5sb+sLn3VMhGFCzX8pDznw+HiwODuNzFsyXihM1kSFv2ff4l3OgVFp0lxlgICa6pRKlbrpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4683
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



On 18/11/2026 9:08, Ruinskiy, Dima wrote:
> On 11/11/2026 11:30, Daniel Viaño wrote:
>> Commit 0325143b59c6 ("igc: disable L1.2 PCI-E link substate to avoid
>> performance issue") disables L1.2 on I226 in probe, in __igc_resume()
>> and in igc_io_slot_reset(). The resume path uses
>> pci_disable_link_state(), which takes pci_bus_sem for read.
>>
>> __igc_resume() is also the runtime resume callback, and it can be
>> called with pci_bus_sem already held: pcie_do_recovery() runtime-
>> resumes all affected devices through
>>
>>    pci_walk_bridge(bridge, pci_pm_runtime_get_sync, NULL)
>>
>> i.e. from within pci_walk_bus(), which holds pci_bus_sem for read. If
>> the igc device is runtime-suspended at that point, the call chain is
>>
>>    pci_walk_bus()                      down_read(&pci_bus_sem)
>>      pci_pm_runtime_get_sync()
>>        igc_runtime_resume()
>>          __igc_resume()
>>            pci_disable_link_state()    down_read(&pci_bus_sem)
>>
>> A recursive down_read() deadlocks if a writer (e.g. a hot-plug event
>> adding or removing a device) queues on pci_bus_sem between the two
>> acquisitions. pci_disable_link_state_locked() cannot be used instead,
>> because on the system suspend/resume and ordinary runtime resume paths
>> the lock is not held.
>>
>> The call is not needed on resume in the first place. The disable done
>> in igc_probe() is recorded in the link's aspm_disable mask, which is
>> only cleared through the ASPM sysfs interface. The PCI core honours
>> that mask whenever it reconfigures the link, including when the device
>> returns to D0 (pcie_aspm_pm_state_change()), and pci_restore_state()
>> restores the L1 PM Substates control registers saved with L1.2
>> already disabled. Drop the call from __igc_resume().
>>
>> The issue was found by the Sashiko AI review of an earlier version of
>> this series.
>>
>> Fixes: 0325143b59c6 ("igc: disable L1.2 PCI-E link substate to avoid 
>> performance issue")
>> Signed-off-by: Daniel Viaño <danividanivi@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc_main.c | 3 ---
>>   1 file changed, 3 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ 
>> ethernet/intel/igc/igc_main.c
>> index 62a7c5178..1b5dcc166 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_main.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
>> @@ -7585,9 +7585,6 @@ static int __igc_resume(struct device *dev, bool 
>> rpm)
>>       pci_enable_wake(pdev, PCI_D3hot, 0);
>>       pci_enable_wake(pdev, PCI_D3cold, 0);
>> -    if (igc_is_device_id_i226(hw))
>> -        pci_disable_link_state(pdev, PCIE_LINK_STATE_L1_2);
>> -
>>       if (igc_init_interrupt_scheme(adapter, true)) {
>>           netdev_err(netdev, "Unable to allocate memory for queues\n");
>>           return -ENOMEM;
> 
> Reviewed-by: Dima Ruinskiy <dima.ruinskiy@intel.com>

Tested-by: Michal Cohen <michalx.cohen@intel.com>

