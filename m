Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620F9606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=f0+q9AqN;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xw+Nydxb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 360BF405B5;
	Mon, 21 Dec 2026 14:52:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rwit1Uqam0iQ; Mon, 21 Dec 2026 14:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9515B405B6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864769;
	b=cCIZjIcRDRdNj00DE6LhVepyk7WJcZdIxJFncz/ZsXKQ+dhoO1uWXxZL90ZT3J2ZMQav
	 bwOHLRJr5GOoLe2cgg5vq9GmcQdrdrrQX2EKxYxCD63Qlu6bCVqm5JMg4uFfqn7LeyP7F
	 3z4QX2Pv2PDuUddaxOdcGzkfmn8qHyZ7xBLCJi9CuEsOH3BNlp2OO23doXwYpU+XEcElp
	 Dwy+kMqVqGnFSS1XozWharF99sGsfi+idjF/k9x/y7zzLOgajV4JxIuQVTckDDTBZz+4d
	 P4YuiOPLSkGUgS/pJPZhlG5yQzf/olAVxGqEVm0ijyr8TBn01FNbHcfzmAE8k2Z0pbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864769;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ID3NWMrBoW1ZzRIdO0XROU+9YK+XDA0VdRg6Dz01++o=;
	b=jeYnXLVYzCVTr4ieHF/UZlr+7uMgUpTPoVWThw3zxtTHV3lp8GLuhe4z7cGASK8yVT+2
	 +GyfTS3ZYmyQdn22InvfEOrX+jXcwLdxPUA4lDtMAoMLhHUycyHNjk6CvT4aIpCLXdDUO
	 zWs+/0yf24ZLvq21K13CLozA78eTZmaqNG4NH4EBVnUeNUrVYslkBNMMYYp4kg+DCHUCz
	 /Wm4Y2v9/Z26iB8EqOSuhD5G0E0RlFf3lLQAguuNVzmkFAtkIevMK5qFk9aBqR/laJAs9
	 equ3QdAdw0h0qEbEXtaDE5g/tbplFR2AhZ0JwpwuSp/OS2b7Khd+P2x1ZGgWzM3bIBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797864769;
	bh=ID3NWMrBoW1ZzRIdO0XROU+9YK+XDA0VdRg6Dz01++o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f0+q9AqNXOHhNjdn5hcYbPLBMThTh92G+1M77jpD3fTWzeCICYpzgJ+pKYsVQNljR
	 nxXLeZrQdoteIcAQfmIgVWraiIxpMPlbxQid8YL7tVCOa8bpHA5kOP+ZEN7vXVUqto
	 uuPUFkmEuGu/DUXX0fAyGm0vepwQwzcfg8SpBbYdXCCF/4SI32HhhNb5lkk60Je9oK
	 XO46IbDQFD4moQw9ueUitpTjgbAUJ73NI7jw1r8XsN2/NFACeN2aW1Vn/Cds9r0yOl
	 8G2gxIkTwWxA/n4igLlYLNFHd9FNTesN657ramCneXGX5AXQfUP9alEIFobm4osFF5
	 +uO6cly9BjVVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9515B405B6;
	Mon, 21 Dec 2026 14:52:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5174F6C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:52:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2E79B40103
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:52:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AJLFFjZc3AqK for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 14:52:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C4F984009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.14
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=tomasz.lichwala@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Xw+Nydxb
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C4F984009B
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 14:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797864766; x=1829400766;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=ID3NWMrBoW1ZzRIdO0XROU+9YK+XDA0VdRg6Dz01++o=;
 b=Xw+NydxbLZ22GzNj0qD+/oQ9T5orQyX9iuozO7BoLJjdvftmeS1UTceK
 BCfo0vYeERVVnEwEGrSoJPYUyZRaScjztq3a0wfmNBMZpMVu8FQog/29R
 kulwhAuOWhWkelPsTwCSt3G2AaQKzVj9S+P2OXFtoUuwEQ13monsHMKpE
 glEhwwD7OxK04hQEnfjbodQUA8DZT+tEN76LTjzFdsuV5SJr9v0alLbIA
 Tr5bYhaztYNNny+cCYoYHAxD3LxAHjjvHpr6YTyVxF4yqRmQvreMlyohN
 LhOsl59tvWmwdojkEc9S8/AhiKe0ws23MiVXnesTLFWBvr+Afk4hh6Y2T A==;
X-CSE-ConnectionGUID: 7YMpCMIORaqnuJ/7wDBiTA==
X-CSE-MsgGUID: yPOkMIAISTKuYQ9fe3XP1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6928495"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6928495"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:52:45 -0800
X-CSE-ConnectionGUID: GX/ZQ/98Sd+ibX2ybLJUbA==
X-CSE-MsgGUID: 1zCTyQikToCM23XVw38IRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19058187"
Received: from linux.intel.com ([10.54.29.200])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:52:45 -0800
Received: from [10.102.88.235] (soc-5CG4396XFD.clients.intel.com
 [10.102.88.235])
 by linux.intel.com (Postfix) with ESMTP id 9E4FB20B8CEE;
 Mon, 21 Dec 2026 06:52:43 -0800 (PST)
Message-ID: <5627c36e-7666-4831-b152-68db963a94d9@linux.intel.com>
Date: Mon, 21 Dec 2026 15:52:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v5] ixgbe: E610: force phy link to get down when
 interface is down
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
References: <20261221121708.1124760-1-jedrzej.jagielski@intel.com>
Content-Language: pl
From: Tomasz Lichwala <tomasz.lichwala@linux.intel.com>
In-Reply-To: <20261221121708.1124760-1-jedrzej.jagielski@intel.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 21.12.2026 13:17, Jedrzej Jagielski wrote:
> For the E610 family, similarly to the E8xx adapters, the default behavior
> is for the PHY link to remain up even when the corresponding OS interface
> is down.
> 
> Add function setting down the PHY config IXGBE_ACI_PHY_ENA_LINK bit
> what leads to disabling PHY link. Make setting IXGBE_ACI_PHY_ENA_LINK
> by other function dependent on link-down-on-close state which is disabled
> by default and able to be toggled only for E610 devices.
> 
> Now ixgbe_close() needs to share some of the ixgbe_watchdog_link_is_down
> code so move the common part into the separate function.
> 
> Align functionality with the implementation of the ice driver.
> 
> Let user to configure link-down-on-close enablement through ethtool.
> Toggling link-down-on-close on a running interface intentionally triggers
> a reinit so that the new PHY link configuration takes effect immediately.

Nit: the commit message says that toggling link-down-on-close on a running interface triggers a reinit so the new PHY link configuration takes effect immediately. While the interface is running ixgbe_is_phy_link_down() is false, so the reinit does not change the PHY link for this flag, and the flag takes effect at the next close. Not blocking, just pointing it out.

> As WoL and link-down-on-close are 2 contradictory features ensure
> they both cannot be enabled at same time.
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
> ---
> v2: apply Paul's notes
> v3: use e_err
> v4: mutual exclusion with wol; do not reconf on link toggling.
> v5: move setting IXGBE_ACI_PHY_ENA_LINK; add helper
> ---
> ---
>  drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  1 +
>  drivers/net/ethernet/intel/ixgbe/ixgbe_e610.c | 88 +++++++++++++++++--
>  drivers/net/ethernet/intel/ixgbe/ixgbe_e610.h |  3 +
>  .../net/ethernet/intel/ixgbe/ixgbe_ethtool.c  | 30 +++++++
>  drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 37 ++++++--
>  5 files changed, 146 insertions(+), 13 deletions(-)
> 
Thanks,
Tomasz

Reviewed-by: Tomasz Lichwala <tomasz.lichwala@linux.intel.com>
