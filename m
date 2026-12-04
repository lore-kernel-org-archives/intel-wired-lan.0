Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8406A606A33C
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 16:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Z0tn49iU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=G5evzuAa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6162040EC6;
	Fri,  4 Dec 2026 16:21:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WJNv3rQ6XUdm; Fri,  4 Dec 2026 16:21:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5582F40EB2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796401311;
	b=o7HRazhkOksygZ/peF2/HVkyLQkCpQ9WsesQ+BNCi7J3QBb24yvf2qFYB5G2x5JNy34N
	 m0aSePS6gL/+knK0O6+XCyHkawkCqa4kwUBez1zu15R4ymnKbHj47+iNErqZ/tvVa2Neo
	 SzGwqVz9rfnydnxnwuLp6B1dYRUz8PsrK6SZaM3DNPj5q4m3UDJ2+P1hThO134WYI2QNf
	 tURD/ZdbyXBpjS6og4wRFaUGGMCpk1dWaBNTNU3zoy1+jDiasPMaFD0omI2oYIiAz6l6D
	 FYVZQZSqll+84xnPmp8LQBmPSuVm+yPnTud4y4ScWl1K1j96wRgQotvVUjwdjgH3h5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796401311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:Date:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Kp9NaYzHLYseRxhZWlGyYN+tlBGR8FGFbuiyaKo+i/Q=;
	b=f9dOyHok/A24nYyNvMigEPG5FiVaj0xbi1yyT6zFh7ffjNyD+Cq1BNiLJLfNyt98TmD9
	 5Uwhb+tCiYKYDMb7MA4tWYsZscd2/eJVP9UhN6c2wPEHYziTXpXzd0shzLhLVwm8GMEey
	 b1wmG/OICGuUp2Tm0d9Xi9DG9Kct6w78TReVzGHbzm8oqagEA8dED76Ssow18/QQnAnQU
	 s/677RJmazhOXl7aPahiFjsWpxaIAXKtozewfqxRE9VE4ZgtFLVQHsYvkScPrXrctd9Fg
	 XyQiu/GvjJHMxD6Rzp7sNwebF6h92wsyIwjR5W63E41QGRf99+epx5tp4NbjyTBzSvQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=inode64.com;
	dkim=pass header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=G5evzuAa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796401311;
	bh=Kp9NaYzHLYseRxhZWlGyYN+tlBGR8FGFbuiyaKo+i/Q=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z0tn49iU3PlQlIUw/5rwRJe82t0jaUMuuC/H27IxgomHKF92ZHNb4kiNM2JtzTF56
	 3tpIMU+wGulMEnasXL3npZLPKm/h5SqwVFOvwOeOHIRNZUxpqEONOtN9ULGlDyHnTq
	 yzmmT6AJU+2UIXQZYdBC1REzHjEV5Uk3ri+GnogM8MEOBfyXZX7HwcrBj4uHmCTChx
	 HByd+Xv8ffcCDivOgutjKQ42MYlksU2w1sfnUQL8yUPUC/zyPdJnt7RQZDmOQE7vns
	 BjdcrRFO9Ql+Af5IZu0DJ1nSdIb7vrBM432lr/+mjg//+m7pv/XvUOJNVQCPW3CxNE
	 OBVnOyCV2AtVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5582F40EB2;
	Fri,  4 Dec 2026 16:21:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 939AD2A8
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:56:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8594A40E09
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:56:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nw0-RrbtxMei for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 10:56:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B36D040DE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=5.39.18.109
X-Greylist: delayed 111 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 04 Dec 2026 10:56:06 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=inode64.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256
 header.s=kvm9 header.b=G5evzuAa
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=5.39.18.109;
 helo=kvm9.srvdr.com; envelope-from=ffelix@inode64.com; receiver=<UNKNOWN> 
Received: from kvm9.srvdr.com (kvm9.srvdr.com [5.39.18.109])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B36D040DE9
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 10:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=inode64.com
 ; s=kvm9;
 h=Date:Message-Id:Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Kp9NaYzHLYseRxhZWlGyYN+tlBGR8FGFbuiyaKo+i/Q=; b=G5evzuAanVs2BdiCOb5hYGy4sL
 UwzfB0yp9zA33rhTJwA7mxyKsLvJztPvGLXrAUe0a14o4Vydu+WGN/XYIlvg1svDVwYZyxOj1nTex
 AOZ99i6mGxumR3k+VE5xfgac5xQzbo0ilmkmB8Li69QPnL8MSEbRWzJtmv+r4S4xBm50=;
Received: by kvm9.srvdr.com with local (envelope-from <ffelix@inode64.com>)
 id 1xZQvY-00000000Jt6-3aZY ; Fri, 04 Dec 2026 11:54:08 +0100
From: Francisco Javier Felix Belmonte <ffelix@inode64.com>
To: Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=fixed
Content-Transfer-Encoding: 8bit
Message-Id: <E1xZQvY-00000000Jt6-3aZY@kvm9.srvdr.com>
Date: Fri, 04 Dec 2026 11:54:08 +0100
X-Mailman-Approved-At: Fri, 04 Dec 2026 16:21:48 +0000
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 17:01:46 -0600, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.

We hit the same crash independently on 4 Dec 2026, on a production
KVM + Ceph host, so here is a second data point for the patch and the
stable backport:

- Kernel 7.3.6 (Gentoo gentoo-sources), not tainted before the oops.
  NIC: E810-XXV for SFP [8086:159b] rev 02, firmware
  4.20 0x8001b91f 1.3346.0.

- No XDP program is attached to either port. Without a program
  ice_run_xdp() returns ICE_XDP_PASS, so every received frame goes
  through construct_skb and any ice user can hit this, not only XDP
  users. It may be worth saying so in the commit message, since the
  subject reads as XDP-specific.

- The trigger was memory pressure: swap was full and the task that the
  interrupt landed on was in direct reclaim (zswap writeback to swap).
  That fits napi_build_skb() failing its GFP_ATOMIC allocation, which
  leaves no trace in the log because napi_skb_cache_get() uses
  __GFP_NOWARN.

- Because it runs in softirq on hardirq exit, the result is "Kernel
  panic - not syncing: Fatal exception in interrupt", and the host
  rebooted (kernel.panic is set). A second CPU oopsed at the same
  address before the panic, so once memory is tight it is not a
  one-off.

- CR2/RAX match yours: RAX is a 16M-aligned struct page address, which
  is what virt_to_page(NULL) gives, i.e. xdp->data was NULL.

- The code is unchanged in v7.4-rc5, 7.3.7 and 6.18.66.

Trimmed oops, recovered from efi-pstore ("?" frames removed):

BUG: unable to handle page fault for address: ffffefbe3e000010
#PF: supervisor read access in kernel mode
#PF: error_code(0x0000) - not-present page
PGD 0 P4D 0
Oops: Oops: 0000 [#1] SMP
CPU: 24 UID: 267 PID: 54622 Comm: msgr-worker-1 Not tainted 7.3.6-gentoo-r1 #5 PREEMPTLAZY
Hardware name: MSI MSIS366/S3661, BIOS ES366AOC.10K 01/15/2025
RIP: 0010:libeth_xdp_return_buff_slow+0x2a/0x40 [libeth_xdp]
Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 b0 fe ff ff 48 8b 3b 31 d2 e8 76 f1 ff ff <48> 8b 78 10 48 89 c6 e8 5a fe ff ff 31 c0 48 89 03 5b c3 0f 1f 00
RAX: ffffefbe3e000000 RBX: ffffb04300718e10 RCX: ffff9d318028e8d0
CR2: ffffefbe3e000010 CR3: 00000001eb2cd000 CR4: 0000000000750ef0
Call Trace:
 <IRQ>
 ice_napi_poll+0xeb4/0x1080 [ice]
 __napi_poll+0x103/0x1f0
 net_rx_action+0x145/0x290
 handle_softirqs+0xbc/0x250
 __irq_exit_rcu+0x9d/0xd0
 common_interrupt+0x79/0xa0
 </IRQ>
 <TASK>
 asm_common_interrupt+0x22/0x40
RIP: 0010:_raw_spin_unlock_irq+0xc/0x20
 raid5_get_active_stripe+0x183/0x430
 raid5_make_request+0x20f/0x14b0
 md_handle_request+0x1a1/0x370
 __submit_bio+0x76/0x1b0
 submit_bio_noacct_nocheck+0xfd/0x350
 swap_write_submit+0x2e/0x50
 shrink_memcg_cb+0x1ea/0x2a0
 __list_lru_walk_one+0xe4/0x200
 list_lru_walk_one+0x7/0x10
 zswap_shrinker_scan+0x4c/0x80
 do_shrink_slab+0x126/0x360
 shrink_slab+0x2d4/0x490
 shrink_one+0xd8/0x1c0
 shrink_node+0xb9b/0xe90
 do_try_to_free_pages+0xbb/0x470
 try_to_free_pages+0xb5/0x1c0
 __alloc_pages_slowpath.constprop.0+0x769/0x1420
 __alloc_frozen_pages_noprof+0x33d/0x3a0
 alloc_pages_node_noprof+0x37/0x60
 skb_page_frag_refill+0xb6/0xe0
 sk_page_frag_refill+0x18/0xa0
 tcp_sendmsg_locked+0x2e1/0x1230
 tcp_sendmsg+0x26/0x40
 ____sys_sendmsg+0xac/0x250
 ___sys_sendmsg+0x63/0x90
 __sys_sendmsg+0x5c/0xc0
 do_syscall_64+0x82/0x1260
 entry_SYSCALL_64_after_hwframe+0x4b/0x53
 </TASK>
---[ end trace 0000000000000000 ]---
BUG: unable to handle page fault for address: ffffefbe3e000010
Oops: Oops: 0000 [#2] SMP
CPU: 15 UID: 267 PID: 61928 Comm: tp_osd_tp Tainted: G      D             7.3.6-gentoo-r1 #5 PREEMPTLAZY
RIP: 0010:libeth_xdp_return_buff_slow+0x2a/0x40 [libeth_xdp]
Kernel panic - not syncing: Fatal exception in interrupt

We had arrived at the same change, so the fix matches our analysis.

Since then we have applied the patch as posted on top of 7.3.7 and
rebooted another of our hosts into it, with the same NIC and firmware
(both ports up at 25G as Open vSwitch ports, no XDP program). It
boots and passes traffic normally, with no new warnings in dmesg.
That host is not short of memory, so the failure path itself has not
been hit there; the host that crashed gets the same kernel next. With
the fix, that path bumps rx_alloc_fail in ethtool -S instead of
oopsing, so we can report back if it ever goes up there.

Tested-by: Francisco Javier Felix Belmonte <ffelix@inode64.com>

Thanks for sending it.
