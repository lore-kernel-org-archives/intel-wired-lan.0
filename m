Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02E7606AA1D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 22:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=QyAJNZ7F;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fnVrjo7N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B09281157;
	Fri, 11 Dec 2026 22:50:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pLOwemCxVzu6; Fri, 11 Dec 2026 22:50:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B916D81E5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797029422;
	b=DXuWq3+AzT/rOVdy4Xtp6v7jN/IThIHRUDYi0xVjlHiD74Jq4cw+O0YUAGcP+6iZWK9M
	 9PT7Dk+XNpAhFKv049qQqhF+sbKxjNGsbStrTs5vQG9espxXb5YTjLbOIG5lU8aws7wBH
	 Ep2iGtPWylsdkZPoA02U3FzHRLEQWKnfQQU6zTss+YpfbJQjVv/cc8nMCuju1hxcJ2ZSd
	 6ohJWY6QFzgvrFXsC0qyodzGz3Ar56ct5fUWbmm+zqH0mSzYQXroHuQ7uNnmdJWjw7d9Q
	 56FQrUJHrCi5qHxZJ8FL1a3K5eUjuZqg70MPBkLM3/71o6Pn89KXsCyI1d2duWTX68A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797029422;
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
	bh=3/X86Qg7cj44/a3Zq9G7dnVpUIVKWYi1swX82IMHHJk=;
	b=AiA4UWcdr8XA4y4YEE/TyYEglXB5r9GdYSubCevrZWWpxlf6sPXKRdpND7n1k1TwpM0D
	 TUj/+RjH648f0+UaxDM4oSaBwBP6rJ6jTT9/4BoBNzPJZxTeNNICVaJgs9G/TK1H+fRfw
	 ktINI3yZsfJo8szZM8WAMCIs6+wkL6QnTalCWLbdat9HWDBVWl38IiztRGAIKM/FjtVN2
	 2WJXFSVnHDboo1nMEAWlHH/unOH8BVcdc2VXXYPU3wwIxUGVEKHRyKuUOa9ledXx2ca9P
	 XjdmwU8DHyisaNnajjnKgP/j9w0u2mWVQ3q9LS04Ntx5AkgPrjqt0z+cGWtanufTH+A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797029422;
	bh=3/X86Qg7cj44/a3Zq9G7dnVpUIVKWYi1swX82IMHHJk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QyAJNZ7Fm77fdnicLELRxBunh0Xcm1wLhpn68Cx3XrOjwlVpL5za9TjGsMNsBNkak
	 S3XAeQG/E2L26sQwg15S9hXItK3qdSwj5/VrlTQ0zoq+uh6E2bkBoU4AY0Oba/+Dl1
	 BEiyKr7rOSMh5gEeX0KeXOwx8Fd5SdUXL8GX9rHm4PgDZkogXVvFxvO9iGY3A+h4yb
	 isALLnnEFimyPxbjjTcf9aVM0XMl9ju61gQ8vdQYUonmua9F+0Vuv1aaSiOrSXlrU0
	 V46UUmVBMd95t0HFVZPfC91l7e90W7E0Qv5Su8IeLeOvRMThVqjrkRYauMX1ouyiKI
	 rSPnUz4BP64qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B916D81E5F;
	Fri, 11 Dec 2026 22:50:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E4CA364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:50:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 13DA9405EE
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H2VnAtTysNRX for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 22:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 523D540149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=fnVrjo7N
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 523D540149
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797029421; x=1828565421;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3/X86Qg7cj44/a3Zq9G7dnVpUIVKWYi1swX82IMHHJk=;
 b=fnVrjo7N84UFq8m6N86vpzud1dF6yCGokMhOd+rRnSYQlHp/k0dyenot
 qzbGBTtrEU5VqZ499CdnAcHAdLAt8ucnK/+4q/bD97PXoleMeZrW8e6Gi
 StGPgHi7CZMnF3OvM9L9boq2ob/hdZoPtdpyRESq3nKrJeI6hbulhCCM9
 vmabjAJjk5A3wGOFpHrButqKgSU4IiZftg8VND8BHrOx3CPBO+VJtMKOE
 VlgaXsXGh7khdDLf5KZlP3OIRshg1gXf5cifakp5ZpHpfHz3CYxs5sSqp
 mbRSCDJn8lIwlfrMA3zyW7LxVCDOLIpaU+ODUiipdcjgsCYs5DkCiOSFb Q==;
X-CSE-ConnectionGUID: I9+nCeEER5aQV4WIwyHAbQ==
X-CSE-MsgGUID: EZOeWeJbSdil5XB9iABZ6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6039592"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6039592"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:50:19 -0800
X-CSE-ConnectionGUID: UkrW2eJjTnaxBeuTBvBL9w==
X-CSE-MsgGUID: 3won3pTcSleLHS05IPAuuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15770463"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:50:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:50:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:50:18 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:50:18 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB6908.namprd11.prod.outlook.com (2603:10b6:510:204::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 22:50:02 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:50:02 +0000
Message-ID: <1c8a0ef1-0ded-4a7e-a8e4-ac755ccfcc92@intel.com>
Date: Fri, 11 Dec 2026 14:49:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed
 mapping
To: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
References: <179682498295.1750510.6111917676203606469@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179682498295.1750510.6111917676203606469@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0360.namprd03.prod.outlook.com
 (2603:10b6:303:dc::35) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB6908:EE_
X-MS-Office365-Filtering-Correlation-Id: 63209227-6431-4383-7cec-08df57d91741
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261102123227099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: cgvGJwjj+eoyeqwZlUmGzZa6T5qKkuE3e3RwuJDajssvbo6tX6ddtjjpSRO29asH8wDAQZ2R8yLl8QbdFki0ZsnrE3huVMOMVRcnvFwDxxbjAQyxyhwBGQpJoaVy8VVE7oBtliQHzC3RzLy6KvotiEjGZMg9wotDTN08wx3u8dBiGYyuDWUizdM8gUVRX8RYRrbgRB9b8X7E+DgQkS0v6U8MznYgaycTuobiZkyFuxOIrjqn4yotgZ/VmYcBcKTZf4IsmNLgcw3gj6+J5JRGATA8YnQKacJLP/puuIzJI3enSt4kLKdftzLp7kwYgv6ciE+ZJS8XGi03Qk19KbFBxXdo2C6qoIk4IncuPmCH79TAmt4ciMXfODF62SQ0LdGPdquRqRhlWePvtmZYC84+MhYlXmHJJkGN82ZwtBhN1Hl8fPeenWMNhRu2T8htL2Hpqgc/0EdIETwdTDLFGFenFMyWkyCDx4KWr028gjaa3lBDpLu1yKjUMEJq9m/DZ10Zoq0ees6s+L4iRV3FNBANsjJxNFYzgywYhdiEaeBOaMJHnqYjAmzknSEwQUpbJ+ODWaRpPgvfwqPFzQ4Jv3Bg/EZCLKHJdwMiPvn4YkZn1z182gXlrLSGyTlEDA2M0lL/tb68TM8cZn1UVkC8y5rNn+VMkhveIF4HOsUjmS245bs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVJZdEg1MUJqWmtsZlllY2ZKa0lXRGNnMlN1R0FVQm1Dc0RocnZmb2w3K21O?=
 =?utf-8?B?QjhkWXFwRmxOUloyd2tMdDl3SzJtQkZXdEFwMUI4VmdzeTFTWnltYk45NzBE?=
 =?utf-8?B?OXpBUFcvcWIwRDlKNHFYYmxQcVFRQkMvcFMyelI4aXhiNGU4Z0pGNXBoWCto?=
 =?utf-8?B?MTA0R1h5NzV0MGIwQ0tLYVoxWWZ3NWNPVksrRHF4dWtFU09nSXZLSkRaK0x1?=
 =?utf-8?B?NnV6T2FNTk15bmovM2hyR0VZVXd0dFJVMzhUcTlKbE9sT3cyblZUaG1hY3F1?=
 =?utf-8?B?SStNOUp6b3lvcHV3VnFRVGxVK05TWnRPQ0kzZG1EaUR2MDcrUUZwR0ZEckkz?=
 =?utf-8?B?NVJ0N2Ixc081MmFacWdLNkRRWUV1elJaRUMzK3IrZWR1bzVwYkpBWnc4eG5z?=
 =?utf-8?B?d0JoY0J3MDI3cmhaVmhEWm1HWHU1K2ZuTis4eGc1QmI4ZXptNnJBaEJHZUZC?=
 =?utf-8?B?d1h1c0Y0Zkp1R3lqQ1F6aUs4VkQ0Vmo4d3YvUU5JVnBEakU3TkdmYkdSUG1Z?=
 =?utf-8?B?V3FoUmJwK2hCSzU4WVBzcEFjUTJVbVJBZkJ0T3I1YWRPU3gvOG02ZEovUExM?=
 =?utf-8?B?d3JWM2xHOTNIYkhFOVhRREFmTFkyUHhBWFArdU1oVUZBWC9IQWhKL2RDUDFT?=
 =?utf-8?B?VFZ6VXF3aTJISTVyMndzM3IyazR4RzdzWkJhRU05a0VGZEluVFVJdEhObEhr?=
 =?utf-8?B?TTNWd09vQVdQVVVlU1ZYUkZCYlJkRE9lRDNDMGRCa3Q5VFV3MytiREpSVmRi?=
 =?utf-8?B?a2hxSGxsYnJjYTIzcld0OFhDZzY1eFpMREh6SG4wcGg5QzF3Q2hDb0hZdmZz?=
 =?utf-8?B?eGhyN0J1NXZLcmFkZzdFTEZ3UloxeDRUbkZBOGR3WCtYSmZGM1RyYVpoNFQ3?=
 =?utf-8?B?b2ZoK1hlckhWV3hRZUFNVmdCb2NvdHJNNmgrNDV6dmx1WlNCSHdNVEpCaXVI?=
 =?utf-8?B?REYwNXpMUGpRekUybEFiUGI1L0lEeGJNRU5CNURyWGRmejJIemRSMFRUSWxI?=
 =?utf-8?B?d09NSFBVU3lGOE5jYnQyQTBQU285aGN4bWVlUk9rTldueVhOUThDMWR6UjN5?=
 =?utf-8?B?K1hCNEdETVIyL1pQYXlFVFdQcVdOR1VrVFk0WGsvYk5NdFI0VEpVY0FVMU1z?=
 =?utf-8?B?SVhFOVAwUjYzWE42OFVsVUh3dm5xSjVjN3ZFRi9RWFROajdiUmJyUWxKVW5o?=
 =?utf-8?B?L3hJNWdjQzkvVGxkVFBDQ09MZ1hqY0VDRXhtZVVTcWgrRDRIcmRZYjMzemdU?=
 =?utf-8?B?OHUyelo3Vy9zZGtFS2I2Ky9uSVpwOGZXNFZSeENZbDVnemlmaVpZeVk2RDBI?=
 =?utf-8?B?Y0JCbkp3VENYOTJFQmY4bDZ1bDBLc3l5ZCtZazFkNWNWbUovVlFFMklORlBN?=
 =?utf-8?B?NUljYUExenRhMkl3MzBTem04V2dtaUxCZldFZmZoZGJJK0JaMWh3TThWcmtS?=
 =?utf-8?B?T21yVitrUDNKbVhSL2dNbnJjUldFYjh4SzZsbmwxQ3FDTHFLR0VOVldCdUlP?=
 =?utf-8?B?T2I2YnlERFdkdmVyOTduMWNmTVgxbURKcytHNTVxbXQ4akduUjNpOTQzazlN?=
 =?utf-8?B?Y1VuVGlVMm1DQ1ByUUdROVRqOU1mbW9QdGVNUm5EZGI3aU41c0wxQ0FSWUlC?=
 =?utf-8?B?eE9wR1JjZEc0bk91dWQ2bmt4Rm1FZFdKcy82R20xOVVOd1pTR2RoK1I3NThL?=
 =?utf-8?B?K014ODhHS09TT1RHQ0lJU3VzcFNrVHhmMitmcURkMnJHWnhtWnlNK0RTa3Vi?=
 =?utf-8?B?dkl6UlhsR3c5eklTeDJxMW1sM2JsYmVTM3RGTWpsR3dKUW8zQ041ZExpbGV0?=
 =?utf-8?B?bTVQaFduQUM5RjRzdGlBWEpXTFZUQWlLelhJRHZtaStTNm03Q25oS2FMYlY5?=
 =?utf-8?B?cUFYMVB1eGJvcGZBNTNyUm03VitORU5KTHBvLzI5d2FHTTRSSDdvTUUzUGdJ?=
 =?utf-8?B?TnhQNm9BR1JUVWtuR1hndzVWZ0tSd2I3Y1I4YUI0b0MyQVNacW95bGpnbUh5?=
 =?utf-8?B?Sk9TU2psa3B6L1BNRExBOFUzTm5JZXIyTzF4dituTllXZTBYTU1qQWZUSlJN?=
 =?utf-8?B?NE1HZzhFOFptd093Yk9JN25FdmZnVndaUDBlNTJTODRrSXUvcUpoOVROMkdF?=
 =?utf-8?B?RVhzLzFjdWhiWU8wNDNXVjJZOFMveFlNSGxZZFl3NEFuZ3FRM1BJVFhtMWxl?=
 =?utf-8?B?Z1dibVBYcXJxOWdwNE42MHB5S0U1ajJlNFJldUdQcjloS2xFb2Q1Q2pJZm51?=
 =?utf-8?B?c2ZsbWVyRW8wcHp5a0x0SnRtU2VlaEFLUlF1TXhUK3F3QlNDOCtCVjlVWmNy?=
 =?utf-8?B?OEttMnVJVGxlVzY3K0k0ajRHZXVCQ3h4VXNWQ1phZnNPcTdQNzlBZz09?=
X-Exchange-RoutingPolicyChecked: XJlEb84Y4DMSxbFDUAZG4ZQYJTtp53cEUf9Ji6c0hkHFYNiXUUvoKQxigJkeVDz2JPwkjdAyI/OcxMwCZFPSj/9ZGrGYjgxMRCiHTBIW8J3kUYoTVHvkEHCcwPXmqqYImBcKl/FDW8AxagxqVIInTUgI9aV6O43HROxC0cN9kCM0SBJjbG6VCoX3JkjEe1gkHiIWDkvOiKIZUvqQV4rnv9qKa8XNJkhrBkGbPACnhZ0bU3zrkSGw9ZBExh8rcV4enl2L0Ki9YkPcioxXJUVAnwAjr14IpO0RdNHm44DgrxzvsU9BcTA4nDdVseF5euxG7o0Qdbx3G+nKUjYMaSd0Xw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 63209227-6431-4383-7cec-08df57d91741
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:50:02.1481 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qLaz/y2lwUacD45jNqdZ5UyT6c0aiGOBjwozGubpGh0pYGuHXJYnh6p+WBjjc/FYQyjAgQAajReL3/xnsIJ8XZEKzNDEEh/C7wrgMhPttQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6908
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/2026 6:03 AM, Alex Guo wrote:
> ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
> which contains a 200000 entry since 200G support was added, and
> translates each advertised speed with ice_speed_to_aq_link(). That
> function has no case for SPEED_200000, so 200G is translated to
> ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.
> 
> When a user advertises a 200000base* link mode with "ethtool -s",
> ice_set_link_ksettings() then finds no matching 200G PHY type and
> fails with "The selected speed is not supported by the current media",
> and the bogus UNKNOWN bit is stored in req_speeds.
> 
> Add the missing SPEED_200000 case. This completes the 200G mapping in
> the same way as commit 2a6d8f2de222 ("ice: fix 200G PHY types to link
> speed mapping") did for the PHY type to link speed direction.
> 
> Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
> 
> Evidence that the bug can trigger:
> - ethtool SLINKSETTINGS -> ice_set_link_ksettings()
>    (drivers/net/ethernet/intel/ice/ice_ethtool.c:2600)
>    -> ice_ksettings_find_adv_link_speed() (ice_ethtool.c:2487-2498)
>    -> ice_speed_to_aq_link() (ice_ethtool.c:2436-2479), no SPEED_200000 case.
> - ice_adv_lnk_speed_maps[] has ETHTOOL_FORCED_SPEED_MAP(ice_adv_lnk_speed,
>    200000) (ice_ethtool.c:421), so advertising any 200000base* mode hits the
>    default branch and ORs ICE_AQ_LINK_SPEED_UNKNOWN (BIT(15)) into
>    adv_link_speed; ice_set_phy_type_from_speed() then finds no 200G PHY type
>    and the request fails with -EOPNOTSUPP (ice_ethtool.c:2741-2745).
> - ICE_AQ_LINK_SPEED_200GB exists (ice_adminq_cmd.h:1269) and is handled by
>    the reverse translations (ice_ethtool.c, ice_main.c, ice_common.c).
> 
> Similar fixes:
> - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
>    omission from 24407a01e57c in the other translation direction.
> 
>   drivers/net/ethernet/intel/ice/ice_ethtool.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> index dffa213734f1..869477d27b31 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> @@ -2471,6 +2471,9 @@ static u16 ice_speed_to_aq_link(int speed)
>   	case SPEED_100000:
>   		aq_speed = ICE_AQ_LINK_SPEED_100GB;
>   		break;
> +	case SPEED_200000:
> +		aq_speed = ICE_AQ_LINK_SPEED_200GB;
> +		break;
>   	default:
>   		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
>   		break;

