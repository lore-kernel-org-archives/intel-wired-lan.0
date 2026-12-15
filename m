Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F7D606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 17:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OTNKGkIF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=IMpxth6F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E48A560B0A;
	Tue, 15 Dec 2026 17:41:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lUlQ9ciGH-c8; Tue, 15 Dec 2026 17:41:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BFD1860AF9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797356504;
	b=dNzsC2lW8g9hzlkeWCAhnEgJjlh7dbHvCDUL23JgNJdNrMBaCE4ccqPQ7K/GB7+CrAH5
	 TrnRyp7kuR51YmdoHxkrQ3Hq4CuaY/ncpUMHZm6gC94GdOx86lnEg+jv5ybeF3eJQVy/l
	 qh5Ma1TCMwHlTF7AwsUphPp3jaemW1mMIY3iLzquk+KW3+iACNkXYK9YSSZ9HbJZSJdbR
	 30G7H6nQUuP7BAxZw2bpYiFVwU1q+1J2ImhCxED98j2rmnCCrix4uzKpXI+eJuzPvEA53
	 LMBgNUhsff7blUwCsSu3a/a7M4CGAA62bHRbKtL8+4hPnIJ6VQb1iYs9bL5KaD+mrXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797356504;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZRO9InQRXLNUYJCDo7icYRNHwOutAmTIaw8+Aff/KNc=;
	b=lxdKTwSMB5Nc1TTmE54gdtfLUrBrx0LmHwLwLtQXd6LCRcb17Z2o5CFy0wKpahoeMnTM
	 aiwRG9B9JUGRFtJH3o1fPb8YMcMl/Bp/1Cwme72XEfZWRLq7KsVUOl6SZpGubW5kdS2mf
	 6lxMy3VPVG1rnknYq/+5UplzNZpHbDgPQBv8H/RD4BD8tEXN6z9rPzOcY71VsC474xcR1
	 T5p9guSxENUhuS37jFV89vsh1IKCSz9JHP/Oc43uza7S7RplSl8EWMyF2zJcs+B5txa4S
	 pMvVYHp/uQSHbNHWZn9H6fEgsmyPnx16b5x2b5YD3Taz4+05qVzUT08vBlf5U4o+2Xg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797356504;
	bh=ZRO9InQRXLNUYJCDo7icYRNHwOutAmTIaw8+Aff/KNc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OTNKGkIF6viF18SXe1IK1hSZ90zu0D/rva4BggzdZP2IyzBigzJab/0rxO1MOKnLl
	 XxA67iTNzlq4lrHE4hK+o5mdm7Jo+cwcTo4TAzOxKxPHcsRXCyJGrlucH6DdpWy6lX
	 OS2JFXOZjoXsSCIXS7w/aris/2u/BIf3BA0uNUW1VCpZAB0dMT/gvQOBWzme4QZAqV
	 yQ+13YTEQbzZb7FFCN29R+LXWTjWxvx7WeHDV888tbpf63wgchfCltyZfYSx7GPUYk
	 d1bKchdL3LqLKcnhkhhsklL/e1rTpWkGxME/WASt0aa+oiEdKdmIJr/pF92QdGn/Vk
	 MPFu7urVXam2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFD1860AF9;
	Tue, 15 Dec 2026 17:41:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 40120D7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 17:41:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 25ACD400A7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 17:41:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OFCsoq9aiPUY for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 17:41:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3F09B400A1
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=5.39.18.109
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=5.39.18.109;
 helo=kvm9.srvdr.com; envelope-from=ffelix@inode64.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=inode64.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256
 header.s=kvm9 header.b=IMpxth6F
Received: from kvm9.srvdr.com (kvm9.srvdr.com [5.39.18.109])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3F09B400A1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 17:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=inode64.com
 ; s=kvm9;
 h=Date:Message-Id:Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZRO9InQRXLNUYJCDo7icYRNHwOutAmTIaw8+Aff/KNc=; b=IMpxth6FMFMBaaFqfy5Pk8cKxg
 28HX9ZFKJPx5Af+4jToA4Y619TN/Flwm4l1xgQTKn7csIIfUopYIFmRgjjDhCGFJtA5busWL3yB4n
 4WfljIpLTR/7kfNJQdVo2S7ckOAKg+nSOFZ/HtlFmL2Gn+PySaLyV0z7Jn8CbktPyAw8=;
Received: by kvm9.srvdr.com with local (envelope-from <ffelix@inode64.com>)
 id 1xdWWq-00000001ynV-3ku1 ; Tue, 15 Dec 2026 18:41:32 +0100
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
 Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
In-Reply-To: <E1xZQvY-00000000Jt6-3aZY@kvm9.srvdr.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <E1xZQvY-00000000Jt6-3aZY@kvm9.srvdr.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=fixed
Content-Transfer-Encoding: 8bit
Message-Id: <E1xdWWq-00000001ynV-3ku1@kvm9.srvdr.com>
Date: Tue, 15 Dec 2026 18:41:32 +0100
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 11:54:08 +0100, Francisco Javier Felix Belmonte wrote:
> That host is not short of memory, so the failure path itself has not
> been hit there; the host that crashed gets the same kernel next. With
> the fix, that path bumps rx_alloc_fail in ethtool -S instead of
> oopsing, so we can report back if it ever goes up there.

A follow-up, now that the fix is queued for 6.18 and 7.3 stable: the
host that crashed on 4 Dec has been running it since 14 Dec, 21:49
CET. It runs 7.3.9 with the patch applied as posted, since 7.3.9 does
not include it yet. Same E810-XXV and firmware (4.20 0x8001b91f
1.3346.0), both ports up at 25G as Open vSwitch ports, no XDP program
attached.

After 21 hours:

- No oops, no panic, and no new ice or libeth warnings in dmesg.

- Memory pressure is back to what it was before the crash: swap is
  full again (20 GiB), there have been about 315k direct reclaim
  stalls since boot, and one order-0 allocation failed inside reclaim
  (swap_cluster_alloc_table, from a QEMU worker).

- rx_alloc_fail and rx_pg_alloc_fail are still 0 on both ports, after
  about 445M unicast frames and 3 TB received. So napi_build_skb() has
  not failed yet, and the fixed path itself has not run on this host.

The other host has been on 7.3.7 with the patch since 4 Dec. It has
now been up 11 days, with both counters also at 0.

I will report back if rx_alloc_fail goes up on either host.
