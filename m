Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F90606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 18:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pyZB1uLG;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E/w0kY5k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 45B146087B;
	Tue, 22 Dec 2026 18:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FRjBWjZACMLq; Tue, 22 Dec 2026 18:10:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A86AF60A3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797963045;
	b=C8T9Cq0SE/VLRpCJta1AJsS91SqHfyU+Zk27B+yWtVkosRXHtEH1dHBnTRfsBuKxyMU0
	 J1Yfnz9gXt16C9+giEvEsGm/YEJqCLKgJVZ+fVj3ckAmm96D4GIJIz/s+rxvdSy/CA3Ot
	 gKl1M3zkRJL/zw80mLKd0RPhecL6StthPwDGgFlLdv+CX9zX0Bq4q89fnd22YGbFjQ1ZQ
	 Hq/VcKK3QRIs8oUOzCmmQBq7aqv8NWPyJ0AvCLUdZlz42TGwYJC9SbLxf0ph0yqYtvKJh
	 /UUobdps6JWptldNj7FmkvruICa3ndieSIQbNXeb80RyQhOQ0lytVahVnPhoOFjsrFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797963045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CwXO4OBL4dLoqmyR/cz7mZFvbqFoQ9NlqUT9sLIyRdc=;
	b=CwJ5ZTpZ6nn43LHEn2Fe3RVjqqdsIzsGh6dBoHA6PGrkB4K7pjX1OUmoBELU4Z93ejrY
	 RTUY9RSPHrJ8PSOmHEcmheIB3n4GXP8d9R068sulJmlcef3PWjBME7JrvxsFHGvWaTeyY
	 iVIrXl6pw7WHq9d034a1D6iiDVm44QgaXq35lNHkH6X1U9h2CwBD6asIuQaHDutPn6U8u
	 CJXMkaScEKIBn01gFcxHxhBp5ydGbFljrHxE+Lao8UC9pcTcsCplIP+CSjlWreP8jcpjS
	 ba1kBK7Poj4FqXfP71npkUlg63fQfg1xg5IkvZ4jmTX136QiaJAPZcdQA0YfK3BNzPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797963045;
	bh=CwXO4OBL4dLoqmyR/cz7mZFvbqFoQ9NlqUT9sLIyRdc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pyZB1uLGEM8Q5UcJBob7NLkb3FBK9vHXx1kaWSgFtl5oxJmAps867tQxaXIttIA78
	 tuH8QNcpiVmLiwkng8zgM+Ypg7lHOo7/+BUSDA63036I3OWSe7WXHTpGk7YvV0VN/O
	 YlC4k4OiJi6if24IKGX3a1BPW+eGWCofqFQnINWdYkufuqAYE34JM9QP3jrLCmW0R8
	 2y7ZQvfjZnysxVMCdlSpxaYGBUYPELesT8vOLIfgJ/oPu+igUoWfaUXpyfN/D/LgFT
	 6Uu9zXU5xBdtYgl7R4EihPpij0xa8DQ0WUGVDclvOhFkjKJ+dJBRpgL6Ln7EqSRlIr
	 l/eSHg4xuWyIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A86AF60A3C;
	Tue, 22 Dec 2026 18:10:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D121352
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:10:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6335C403F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UxQzIw1SZB90 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 18:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 470EA40667
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=E/w0kY5k
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 470EA40667
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797963042; x=1829499042;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=CwXO4OBL4dLoqmyR/cz7mZFvbqFoQ9NlqUT9sLIyRdc=;
 b=E/w0kY5kw8AyVEydQAecSNkjBYhbpisXbMWMEHHnU4atxzaSlNJVkHyJ
 dMv/rpoDESXtS2AiKY+KRmnRkDzSuewqG10cIS0SoW9jn5oTgS+vins7x
 aiDhTo1hJR8UP6y4GT+7fzLyye6PJA8xzDEuf9+m9o4xJJTM2Bm/bVBXw
 L7PQl4qKfhYMBslXKcfyc799i0qK150sZRyEE4eCdWXf9MqkqJrCIMw1K
 IpdDFX80KbRCBH8jt4X1u7aqDcmKZ72Fh4BLYD2E+j0v+NxFUBJSf7pyG
 XZefdTu4xa8b2ZINVqR0xmteWMH9ZYvlUQj9F075HAr7WgyASKw8eJo3m Q==;
X-CSE-ConnectionGUID: onPzU5q5QgyytGg6lgoPeA==
X-CSE-MsgGUID: Z3iW2XWKTrC6K4Sk/mXIsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7084272"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7084272"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:10:40 -0800
X-CSE-ConnectionGUID: 553Euv9jSZ6sd5ZcQgDuLQ==
X-CSE-MsgGUID: ipYsy39iR36hhVgDO0mmhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10675353"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:10:39 -0800
Message-ID: <7291e0d9-00cb-4ec7-af91-67e720e860d9@linux.intel.com>
Date: Tue, 22 Dec 2026 19:10:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 00/13] ice: Add ACL support
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Re: sashiko feedback:
v7 review detected 2 minor issues (see patches 1 & 10), rest are
invalid/insignificant/preexisting IMO. Considering the scope creep the series
has already suffered since v2 (~4300 added LOC -> ~5400 added LOC), mostly
because of automated review, I'd prefer to not send a next version, unless
valid human review arrives.

Marcin

On 18.12.2026 15:00, Marcin Szycik wrote:
> E8xx hardware provides a Ternary Classifier block for implementing
> functions such as ACL (Access Control List). In this series it's simply
> referred to as "ACL".
> 
> Implement ACL filtering. This expands support of network flow
> classification rules for the ethtool ntuple command. ACL filtering
> allows for an ip or port field's optional mask to be specified.
---8<---
