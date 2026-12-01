Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3000E606A32A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 08:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=B5nGY9JP;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aOpKaxTs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0470060891;
	Tue,  1 Dec 2026 08:15:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GpWNXrTlTemU; Tue,  1 Dec 2026 08:15:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1991C608AF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796112909;
	b=HI2ZS+9ebykxze0FzQG2eUedymfrl0f3jW3aispBHyoWI4D7nFEX2p6tOfsUCqQvLWfK
	 cA6IjguF4ke6IyoV24oH6/JJwmlsEFAkDlwqithz+8JxsfQmd8BvV8Xgd3OYWk8OFgtbd
	 vNOj2oiANDORswxxoZ1l63N3fQrQzEJ3GktRuQoHsYq5JbPj1pZ/LoDnyFbTOU0vB59b0
	 S1SD5ipHWqhpy46Rxu4e9Hbzow+UIXa7eHBdrjpugjohqvQ/atF8+q2qZEzFzlbckNVLg
	 7wQ9a1gnsupM9Z7WU+FzHoMSlUWLayLELj3OZU7RmU8PHD+k7DAxJQcqLGX7hkxTPGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796112909;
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
	bh=uwg4v6OqWuYP49kRqK+Nwj9hqA3VO6Yjfj0+k4mfgWc=;
	b=lQNeXXgTZqmcLY0W6X6UjLjk8Ux8oJ4VnC3ZoVBQy/y7vr+vI6Z2nPSr7ens5PJKFON4
	 BCXH45oaQgp1rWssuymeHC9sLUXEXgBOBvjhcrr+sDA37pvqsFH6yAOS8W1UX+3etKt/P
	 TdX0ARkgBv8xa63q+cY8AP67fnE2RhN7Kbz7lLwO6sh7k6bXleRSPwyn7u8wb8bowvVCp
	 lIXDgCd6DnPWgaC/TrPWLxa0eBJ0KzXORam+NKsmOlzahgygxBq4KGwZIZMAkcQfjgf6T
	 7E9Cp6kyihYzABuBWGMzdxQoibFy+1zBLqry7tStHcNXykCmxKd4qzRwNfMSDIkK9sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796112909;
	bh=uwg4v6OqWuYP49kRqK+Nwj9hqA3VO6Yjfj0+k4mfgWc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B5nGY9JPTRA5+zfz/lEgrJA/vjYc3bu6Yiunljym1rqP9mvT6FAduhEylxO/QJhP6
	 InEFBxAFYYW8cA2+K0pWvRLRwBmiSZvZEnzwKj4vum167ACbqcJFaiAZoE8zuONAeG
	 Wk9Ju1Wy9/6G0u6367M1xQ8QCCMFVJpFnXn7m6mBZfkAqo0SRh6i8Zmps9INrLodVZ
	 5OpGNsyYRPA4TVfVEZZY1wncsuz8JEIZfAeebaMzvMvG4hpemmYCeDgiKRWa172eOJ
	 P0mzzqhybJWWrPW4DhSvaXr7c7yLf4+ExeC25Wh+Ft2LeJwJ1TVIiERxA5cJW2y/ji
	 A7oNiv+zXvYBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1991C608AF;
	Tue,  1 Dec 2026 08:15:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A26A4158
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:15:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E99D40697
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:15:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kSMaq9vGKlBc for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 08:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 01B9E40669
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=maciej.machnikowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=aOpKaxTs
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 01B9E40669
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 08:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796112907; x=1827648907;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=uwg4v6OqWuYP49kRqK+Nwj9hqA3VO6Yjfj0+k4mfgWc=;
 b=aOpKaxTsobsJj6ccSqYh94SqI9JHbJmF0e3gLdV+s3sAdyKmN735MMHu
 vDf5yp0S/8xXN94zY0rW6rUjOI8r0lXQ45J/g33e5SXMnWlZiJKtK+QAk
 XZDipiaRILSvdsTIwZs/HSZpiiXqJa43zv1Oait3rdofUClG8uY8unnqC
 4TKn13np40o33oKw/Y70RT3TzyabviVM0RSqD8Tq2qVKI1kvNUHtsaF17
 aERPLicNzc6yRAYvFa49KdWA1xt3M2x01BaoYdq/wXyY2RoaNwaGHSfth
 CNbsGptd/1n4O3ncTw3AyeWc3qcuttiLNovn6cnM00ofVH9/y9pegHp2h g==;
X-CSE-ConnectionGUID: rj9LgzY5S72xP3NfEQ4ibA==
X-CSE-MsgGUID: 3iSSpqQdSM6IyEFzLXJNHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4940589"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4940589"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:15:04 -0800
X-CSE-ConnectionGUID: ODY+y48rQCmzmJiYrbxbYQ==
X-CSE-MsgGUID: xo0nwvZuTYeQskhT4TcV2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="12963611"
Received: from unknown (HELO [172.28.182.132]) ([172.28.182.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:15:03 -0800
Message-ID: <0cef01bc-dcc2-413f-9bce-d55365160b64@intel.com>
Date: Tue, 1 Dec 2026 09:15:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: fix slow signal rise on SDPs
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, maciek@machnikowski.net,
 netdev@vger.kernel.org, Przemek Kitszel <przemyslaw.kitszel@intel.com>
References: <20261201080620.149128-1-maciej.machnikowski@intel.com>
 <179611253794.3305.2209520576387952618@kernel.org>
Content-Language: en-US
From: Maciek Machnikowski <maciej.machnikowski@intel.com>
In-Reply-To: <179611253794.3305.2209520576387952618@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 9:08 AM, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- The evaluation is done by an LLM so it may be wrong, if you think 
> that is the case please reply and explain.

This change was tested on E835-CCQDA1 and E830-XXVDA2. It is firmware 
agnostic.
