Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0D8606A69A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KE5abM9o;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E/uiCcml
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85B0183B49;
	Thu, 10 Dec 2026 01:49:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CVieLeLNJoUl; Thu, 10 Dec 2026 01:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9734683B4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796867372;
	b=acT8cjA9qnl7ltRuZBcXnWky4dh4oFD0f3ImMPYcRn+vJ7LOd+X5TdNsz0xcC+gvOcGu
	 q83pCqlji5eHfIuJ1fEPt4Z0oGLsZg6GngrVUP4lBdK0KV+2uyMhH/dfFa94+VBRXn1gS
	 VlIWjFITH3ra3jN3kDBm/6jx/CypDT2SfZV94lNvsQ5HKsxc/ED4faSun4Jr/6ANDgoj+
	 zViuSYQ+vyV/kn6VFgLiz5enV8/ZgdcXYU7e1e1SlkOnk96yCulIcEKX9/SvDp2kj1mat
	 9Ar4KcCxn1SQN4UVtuY0awBibTUrxOHCWZLdbewPE7zkdxDNxtvp4/HoGB27X4btKMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796867372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
	b=RTMTP2+c55NbNRZ7X+z2k5u3svml3yv8w2fJd7OT5YQnh94I9tyP/mGu0n76Fs35MB61
	 qXGuFBR50wsWdM/azAaQle4CWa9KobeApa/0L7xLgPs1/zTAOtBBQ713yxK2vHg4Vtojo
	 asec81ETtvR3m5lHQiZ+TxbzQ7EKIi4pvbwrhNT1sHr4JIppawuHtd1t1gXcky5dG0U5K
	 EBh84vg7N8KMclSkRnGhYUW/+wthvOsk7Xzl+mr5/Ju45zFGhr0LKiJqTSEeiRW0rfuYv
	 9c5ROTbeALJYV4erXIWpDt92k7VUs1n3Ewptxen/BkFBmcVziwUr3Z2BPG4jNvF4/pA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796867372;
	bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KE5abM9owTKX7a/pZnSMSLENVEviu0yD+VYb0z5zVg/uZz8nRa/bDNzy9cdZe6phH
	 rTm1APPEgPTBMzW3hgMeihgIXmy6lok83ZLv5LtCCsuZSj8cFa2/gT2kwOaBlpgzFt
	 a7gL5tATpqn+SiWdw67yYwkOJTNOo0nLB0qQcMex+TVq3WLZKwzABp2C/7KhKtmJgX
	 ao5Fc9jJX03LmKZ4HSeDYFmJixeW4iE98pZqQaeBvpah9U5V2hfbDIDppThfFy1ozT
	 KhTxa1hkCsLFLC1jlWFIT6otGlnfLg0r5oVwleA8j9EozE6Hfbznb+BAp7HDhZpyhE
	 ArandQ6tH43fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9734683B4E;
	Thu, 10 Dec 2026 01:49:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C84D025E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:49:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C59A340B38
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:49:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s8pPWWsfFFoQ for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:49:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA40140A92
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f47"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f47; helo=mail-qv1-xf47.google.com;
 envelope-from=3jguaawckd_cvhkkdlafnnfkd.bnlhmsdk-vhqdc-kzmkhrsr.nrtnrk.nqf@flex--willemb.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=E/uiCcml
Received: from mail-qv1-xf47.google.com (mail-qv1-xf47.google.com
 [IPv6:2607:f8b0:4864:20::f47])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AA40140A92
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:49:28 +0000 (UTC)
Received: by mail-qv1-xf47.google.com with SMTP id
 6a1803df08f44-923d5f78210so2102666d6.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 17:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796867367; x=1797472167; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
 b=E/uiCcmlfdMUMsgaLFPiEZ2l5xhq3tuMvzSsoMeo9a+RE53bW7e+pg3xRz/zdIt+3N
 MrVp++RvPu8B7C3wsQfS06Gvg/sZoCR0a81PjmHNkN7AOTIhaCcxqHxLn1rHa/dhv832
 VWUJrAS9QlE04e8UTKeLxMfQAKBtSWOa5zzrzeds3gOBJXDn6/QF3/4+YbyV60s+L50R
 SCuB7tpNPDjr8IAiEjwl0Pp3IZyHGm18sl4NG4vcgMxC55OF/YtsDDhp853hlNC2i8KI
 Q/yL0V+osjxtcWtjgvTIIdzPgNUF0aVqxHQFtKYKFBj9gV+DXZz5zYTLB/t8E0mvbeMa
 cLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796867367; x=1797472167;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y3EiOybXrPjJiND1QNwJiCtKEQgw0xnOz9isJ5HKc5M=;
 b=lUxCzWp4F6o93Df2G/fK0lobvmj/KAjFOPIeyX98wyQ5oXq2MehXK7wQrhVFvD4+6l
 e1BzbFY0ceokSWwWZvY9bYW4Blf5Z3Ru434+otaQYKUiSUZJFWYPjOCBCZOg3X7P18b2
 dzwUxNNiG4xuIUvEfbPad0TQv7It3rV4Kg+1T6W6B93nQ1PMFZFOdhRnKaxV4wY5iW+H
 wzWWJd57EuEu/hdZCs48BCGicZXPGyNo6XKnsKyj6wEywMvRRfTMymiHGnBjO2mQeTOG
 HDROol//fBiaR5hAADqDsVMIrqaJ4YYUF7Njcy9sZF8/uh3NCwM/oKvy23uFbosko1Qo
 nakw==
X-Forwarded-Encrypted: i=1;
 AL+hErH3i2ZdXGiuGncNUoHkxvD2pvf3OHCjDn7cc/5Si3mMl9Wq47IpuZpTg+g/u1VrFIiWUybQeXWboNcg7nMvI4A=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGBrkgFqz6r5mdcamIj5XEKkau7lqiiBRCTMWytlgdo4qdKZtzJ
 8x9kl2+APjRI0xvcDm7W1ihKLnBuBB5TIztBRdnMAJaa1MmXufPV+4u526G1GpZdIOtCkKMYc67
 Yspn0n6/G1Q==
X-Received: from qvob17.prod.google.com ([2002:a0c:e891:0:b0:921:d7e9:de10])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5295:b0:921:332b:a4e9
 with SMTP id 6a1803df08f44-923c3707d68mr76511366d6.37.1796867366943; Wed, 09
 Dec 2026 17:49:26 -0800 (PST)
Date: Wed, 09 Dec 2026 20:49:26 -0500
In-Reply-To: <20261202002317.3140591-1-antonio@mandelbit.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202002317.3140591-1-antonio@mandelbit.com>
Message-ID: <willemb.1696b1dceaabe@google.com>
Subject: Re: [PATCH net v7 0/7] igb: fix runtime PM resume issues
From: Willem de Bruijn <willemb@google.com>
To: Antonio Quartulli <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Janis Edvarts Lacis <janislacis06@gmail.com>,
 Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Joe Damato <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Antonio Quartulli wrote:
> igb can be runtime suspended when the link goes down (with
> power/control set to auto). The suspend can deadlock with an RTNL holder
> resuming the device, e.g. ethtool (patch 1). Resuming calls functions
> that need RTNL without holding it (patches 3 and 5), XDP and XSK changes
> race with a resume or follow a failed one (patch 6), and devices that
> can't signal a wake-up are suspended anyway, so their port stays down
> when the link comes back (patch 7).
> 
> Patch 2 fixes the XSK pool disable path when the device has fewer rings
> than the stack has queues (a single Tx queue with VFs on 82576, or none
> while runtime suspended); patch 4 keeps such queues while they still
> have a zero-copy pool, so that it can still be disabled.
> 
> Tested with the 82576 emulated by QEMU, with test-only hooks to delay a
> runtime suspend, to make the open fail on resume, and to force MSI with
> a single queue on resume. Before/after this version: ethtool during a
> runtime suspend hangs with RTNL held / completes, and the suspend is
> retried; closing a zero-copy AF_XDP socket after a failed resume hangs
> in napi_disable() with RTNL held / completes, then removing the XDP
> program works. The runtime suspend tests ran without patch 7, as QEMU's
> 82576 can't signal PME. Not tested: real hardware and PME wake-up, a
> real system sleep, PCI error recovery. Not run under KASAN.
> 
> Pre-existing issues left for a follow-up: in the XSK queue disable and
> enable paths the Tx NAPI isn't stopped when Rx and Tx don't share a
> vector, a failed buffer reallocation leaves the queue half torn down, Rx
> wakeups fail on a queue without a Tx ring, and the XSK state isn't
> handled during PCI error recovery; a failed igb_open() at the end of
> igb_xdp_setup() leaves the NAPIs disabled; system resume rebuilds the
> rings without RTNL; and an XDP program is checked against the buffer
> size of rings that haven't been configured yet. igc has the same resume
> issues (see the notes) and also takes RTNL when runtime suspending; its
> fixes will be sent separately.
> 
> Changes in v7:
> - patch 6: only update the software state on a detached device, and only
>   check the Rx buffer size when adding or replacing an XDP program, as
>   removing one failed after a resume with the interface down (Sashiko)
> - patch 7: comments (Sashiko)
> 
> Changes in v6:
> - new patch 1: don't wait for RTNL when runtime suspending (Sashiko)
> - patch 2: the message and comment name the runtime suspended case
>   (Sashiko)
> - patch 3: the work item resumes the device first (Sashiko)
> - patch 4: only zero-copy pools keep a queue (Sashiko)
> - patch 5: don't cancel the work item in __igb_shutdown() anymore
> - patch 6: handle a failed resume (Sashiko)
> - added Janis's Reviewed-by to the unchanged patches 2 and 7
> 
> Changes in v5:
> - new patch 3: keep the stack's Rx queues that still have an XSK pool
>   (Janis)
> - patch 4: cancel the work item before a suspend (Sashiko)
> - new patch 5: resume the device before changing XDP or XSK settings
>   (Sashiko)
> - patch 6: check pci_dev_run_wake() when scheduling the suspend
>   (Sashiko)
> 
> Changes in v4:
> - patch 1: also handle queues with an Rx but no Tx ring, as with VFs:
>   tear down the Rx ring and skip only the Tx part (Sashiko); subject
>   changed from "don't disable rings ..." to "don't touch rings ..."
> 
> Changes in v3:
> - new patch 1
> - patch 2: set the real queue counts on system sleep resume and from a
>   work item on runtime resume, and drop packets for queues the device
>   doesn't have until then (Janis, Sashiko)
> - patch 3 (now 4): link the NAPIs from the same work item
> 
> Changes in v2:
> - patch 2 (v2 patch 1): keep setting the queue counts in __igb_open(),
>   only skipping them on resume (Sashiko)
> - mention the tested hardware in the commit messages
> 
> v6: https://lore.kernel.org/netdev/20261130213740.3323814-1-antonio@mandelbit.com/
> v5: https://lore.kernel.org/netdev/20261124235723.1135808-1-antonio@mandelbit.com/
> v4: https://lore.kernel.org/netdev/20261120210134.133238-1-antonio@mandelbit.com/
> v3: https://lore.kernel.org/netdev/20261119140412.163202-1-antonio@mandelbit.com/
> v2: https://lore.kernel.org/netdev/20261116153041.3002666-1-antonio@mandelbit.com/
> v1: https://lore.kernel.org/netdev/20261113105835.3821433-1-antonio@mandelbit.com/
> 
> Antonio Quartulli (7):
>   igb: don't wait for RTNL when runtime suspending
>   igb: don't touch rings that don't exist when disabling an XSK pool
>   igb: fix RTNL assertion when resuming from runtime suspend
>   igb: keep the stack's Rx queues that still have an XSK pool
>   igb: link queues to NAPIs under RTNL after runtime resume
>   igb: resume the device before changing XDP or XSK settings
>   igb: only allow runtime PM if the device can wake up
> 
>  drivers/net/ethernet/intel/igb/igb.h      |   2 +
>  drivers/net/ethernet/intel/igb/igb_main.c | 185 ++++++++++++++++++----
>  drivers/net/ethernet/intel/igb/igb_xsk.c  |  42 +++--
>  3 files changed, 187 insertions(+), 42 deletions(-)
> 
> -- 
> 2.56.1
> 

Please review the sashiko findings.

Also conflicts, so needs to be respun anyway.

pw-bot: cr

