Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C95606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3nHpizvf;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YoVK86TK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B5EC040C25;
	Thu, 10 Dec 2026 11:14:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sPaIH1uuq1Pj; Thu, 10 Dec 2026 11:14:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B93C140B07
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901273;
	b=lrIk8NVqIfMHYnUxgRHIQJgqAU5V4Hc5OaUqrphq0VaCraQoi9awna7yG8ba9yNSlJag
	 c1sFyYgyRp+gBlNR5krQ//9SM+1U1J2JDl9XigEuYWLeLb8ozM9WHg3jQCi+A6i4tTeOg
	 G3IZdTTgdexpxF2F7/allorC6rYijJIQBedHqCf5EJjP3l/QnCLObSPyo/eSa7XYNoVwL
	 fgdPVnPJdtUb7xovDe/Vn5FF6G+jU3nhuF67WaPVa9UNlXBFFiN1CG5+uP3BrfNKmhsIZ
	 tgpKn9/Vqt/pNOOBw3I5XhGxC8L7LHZEHddzMCtQY68bb0GUhQQG8KWsDjTzgnUU5CQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0V6Hi25VoOm4wNW1l7iyEM3h3SPdAu/kHe3gBJQ1WTQ=;
	b=l5uwNX8X6zhNrGRVaTHs3q75TPWKy9j3FX4ETLa0F50fgcHWh86yWXQ+nqvSn3GKKqkV
	 I3dJEmO40WPwArWE4Fja6UhaxeoGwxR43iRodpIYp3C2dipu+3pq5ZQ/1FttlAhJ2lKCA
	 yaBT7WLfWBj75wSgtElhm4zCwQokORDC4hfKef8gSWwYfJqeLJ0GEgBUPa8dSXxjom7qj
	 ojDPqTeZt2buB8nw2PzEdJ66YYVcW4U7HxnP34oyAW3o2ksTLGImD3v+n+KeXPpBjBc8X
	 qv/K1MgRi1uDUuOtwE7Z7ReECm5U9AeQ9RtDr8yUAfeA/m25lgamOc+6M0qVu7p9Ljw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901273;
	bh=0V6Hi25VoOm4wNW1l7iyEM3h3SPdAu/kHe3gBJQ1WTQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=3nHpizvfyr00GL3/EICQ8Auz4H98aBybuDZOx5a8oNhJ/d8n8zOZCxRcMi0VyEU9T
	 vPwsDh9MT8Wp54q+47TOtsI+3ipXQ/prz+XoGptzhuIAyVzAHvwzIoCDPb3XWVJ41y
	 Fiv9eoRV9NYqFRTP7opsNarr2juEofihpa1z4suOAAFdi0uX5NfTe5TKl6jIvk0Doi
	 7UDpm1yCddd1J8avIzbglOJFX+hQx8aT36DPkvpyZdmopjPltAE+WJoKGry1TiSPz7
	 AOe/NAEu22eH0HusHwGLgj8KTuELEFNd78I2ABRkaw/j3l0KgSFyo8C9OTDwQJzzWG
	 5IabFPhCTkPWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B93C140B07;
	Thu, 10 Dec 2026 11:14:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8324D372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 69508400BC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jinz_4Hb9_dY for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:14:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 89F4740071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=martyna.szapar-mudlaw@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=YoVK86TK
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 89F4740071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901272; x=1828437272;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0V6Hi25VoOm4wNW1l7iyEM3h3SPdAu/kHe3gBJQ1WTQ=;
 b=YoVK86TKXi5efU4VDEh8kzfybrAwK++8/pt/85kFEynJfMdsdalKdqXM
 7P5c72bh7fgDaroTaLr7SH/NVlyEDFhyNbLAxljHjZuDjJpAgnXAwV9Zy
 dUD8pHpvTnr+XGvHc5hofNqu5t+I0CXLB7OcsFj1FbybSm1as65dSO50B
 BZIZIIUj03+hY/bQwfWIMZGytR7JtyZmKVebiOQhDxQBo+wCzwPFBAaMl
 y7zVDTmoTtYQuyQXq5n/q+eG1y6MkzlHsbL4imTxLpBNIaYEFpqfC6AqT
 +gTPtH/cmJ9ytswKm03e0FVqKKkGyD4ADFSQZ9TpBGtZB0rgFiylULDtm Q==;
X-CSE-ConnectionGUID: 05EsrIqdQZ6ajuBO4Ek8mw==
X-CSE-MsgGUID: 8/AsLDayR0qePNJMa+p6FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795516"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795516"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:14:31 -0800
X-CSE-ConnectionGUID: yQWcVIKiRCS0t4UTJlZ+Ow==
X-CSE-MsgGUID: 7I0ZJ/f9SAWLaF1UuWWpgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15360487"
Received: from enterprise.igk.intel.com ([10.102.20.175])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 03:14:29 -0800
From: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
Subject: [PATCH iwl-net 0/2] ice,
 i40e: fix info leaks of uninitialized stack memory to VFs
Date: Thu, 10 Dec 2026 12:14:08 +0100
Message-ID: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
X-Mailer: git-send-email 2.47.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both ice and i40e build struct virtchnl_pf_event on the stack and send the
whole structure to VFs over the mailbox without fully initializing it,
disclosing uninitialized PF kernel stack memory to (possibly untrusted)
VFs:

- On reset notification (ice_notify_vf_reset(), ice_vc_notify_reset(),
  i40e_vc_notify_reset(), i40e_vc_notify_vf_reset()) only the event and
  severity fields are set, leaking the 8-byte event_data union.
- On link state notification in i40e (i40e_vc_notify_vf_link_state(),
  i40e_ndo_set_vf_link_state()) only link_speed and link_status are set,
  leaking the trailing pad bytes of link_event/link_event_adv.

Fix it by zero-initializing the structure in all affected places.
The ice link state path already zero-initializes the structure and is
not affected.

Martyna Szapar-Mudlaw (2):
  ice: fix info leak of uninitialized stack memory to VFs on reset
  i40e: fix info leak of uninitialized stack memory to VFs

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 8 ++++----
 drivers/net/ethernet/intel/ice/ice_vf_lib.c        | 2 +-
 drivers/net/ethernet/intel/ice/virt/virtchnl.c     | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

-- 
2.47.0

