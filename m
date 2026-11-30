Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F92606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=e00F4c6y;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BRYVrCsA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34AA060697;
	Mon, 30 Nov 2026 13:20:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Q6dVqbsqHSR; Mon, 30 Nov 2026 13:20:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A4F56070F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796044846;
	b=kjW94WMHl1R0Jo41wVxt9wOIQxwygH9qgFsgyaljL3kNwmUJKkFkgS72J81ZnFYk+G4E
	 aF8hAIXti4cErTSceVt3uZzzEAbEQDDkLAIOt/C0HZMgGag4HDw6NYwGWv9M/VTtVBrlm
	 wB1ebwKjOE6BPRKOFKKQJ0isZfyr0tvhuio4R36RgC/qhtWsPu/3BkZ7Yc1drcKbhazoR
	 If+N0+hCy4gAv1h8p0Qq6i0RBLBmA+gam+O9yYaOccGCVWwptshvhXo13chRQFbBukzBj
	 2GvqXj8Y8iZH8uXuMLeF3Ki4f74LagwVx6zoHUQCAU2jZh0R4kJYUBdHQ/f1QiLXRxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796044846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iSBqRIJ8VqTzdDGRlYAIjYJ2cauBSrCZ3ZFT07PnA3I=;
	b=BzvbvBdq6IzJ+n0EtDtda+MdEpMSeD7VPn2GKvOSQhUg3jNS9ZhHJJCeDjx6wARFIqfO
	 jWHuCwxnga6/0uKx7TwpeXP6nAjqIKAxO7oJCBFsMj5/3bCBR0KF3abVfwqQF0r9ipeTa
	 jRxA9dyZMva0xI/JtGPpn/VdLLs8Myz0o7YnADMkRRU1s3afWHV0bNkfNRLkc/SYSkaxF
	 a65GzbesdiewaOlig9FtYs4S9JJsHahC5wJuzooxInublSJyEThBFdcdxe8Hm/furpDCN
	 TAvLZx3ZbSyfcHvIjWnN+Rw/otgrEmXGqEFscWKMJJbDqW4COmRKz6WtOK6Wv7hH2eQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796044846;
	bh=iSBqRIJ8VqTzdDGRlYAIjYJ2cauBSrCZ3ZFT07PnA3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e00F4c6ynV5t9jE2/BlHQ3oJRgpp//VBOXxXrKphMW1QxmYoL9audwsNyVcK4sUVb
	 6zsCKCguaU7Tqh5f/Fgbin/Ellp2Jr8Bj1zujgWRwF6nIY/CwYOJKEsVQoIZ+LL52h
	 eCvby1SRYI74UrBQr+oR474nmxf/5QTNt8M3YsZYsbTMLfsjkAB148vXZJMPsSzemk
	 ViYyEo4adsPfboYBixwK9yQ+0oZKPrctR4JsvDcu9NbPtWDylSJzdZajwXydhhqT1m
	 g7m5Eq3RCfHRUpeSPAJkJ88zstWW6EiCckojujpP9PS/xdT7t5dOBSUB1NBXG1lcuR
	 c8VK81Fl0nesg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A4F56070F;
	Mon, 30 Nov 2026 13:20:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B18EDD1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 97B0340649
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xmX5qfzS4Obj for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:20:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A51C740645
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=BRYVrCsA
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A51C740645
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796044844;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iSBqRIJ8VqTzdDGRlYAIjYJ2cauBSrCZ3ZFT07PnA3I=;
 b=BRYVrCsAe4kVIh/89CGf4BoNOATPvDJ28cqqgGXWEvnN4+C5upFxaZJ7wY7PjU1b5NhnV6
 OWIq2uYMlJbA2kaPUP9QXMsm4s1e8ykmF2tGzhmpnO642eWbbwvSP7iYE5kuDuVwtYW/Gr
 gomT68YDCCt3Vd0rcFgndw/FMmCS1HI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-60-gtctHlRfM8q8-nRHEoXGAw-1; Mon,
 30 Nov 2026 13:20:38 +0000
X-MC-Unique: gtctHlRfM8q8-nRHEoXGAw-1
X-Mimecast-MFC-AGG-ID: gtctHlRfM8q8-nRHEoXGAw_1796044835
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 110311802571; Mon, 30 Nov 2026 13:20:35 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EBB7C1956086; Mon, 30 Nov 2026 13:20:27 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Ivan Vecera <ivecera@redhat.com>, Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Patryk Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v5 3/4] ice: resync uplink filters after a switchdev
 session
Date: Mon, 30 Nov 2026 14:20:06 +0100
Message-ID: <20261130132009.1176908-3-poros@redhat.com>
In-Reply-To: <179585821029.3135.15212524449373068553@kernel.org>
References: <20261127085714.1207361-4-poros@redhat.com>
 <179585821029.3135.15212524449373068553@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: kQeOPDH16WA-Nnn9JtBk--RB7cos586etbqmd2e8LqQ_1796044835
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 09:30:10 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [Medium] The end-of-session uplink resync is not retried if its promisc
>   step fails.

Right, and the same holds for every failed promisc step of any VSI
since commit e94d44786693 ("ice: Implement filter sync, NDO operations
and bump version"), because the service task skips a VSI that has only
ICE_VSI_PROMISC_CHANGED set. The next rx mode change retries it.
Without this patch a promiscuous uplink got 0 of 20 unknown unicast
frames after a session, with it 20 of 20.

> - [Medium] The patch adds two more open-coded `while
>   (test_and_set_bit(ICE_CFG_BUSY, vsi->state)) usleep_range(1000,…

The new sections have to exclude ice_vsi_sync_fltr(), and ICE_CFG_BUSY
is what it and the VLAN ndos already use for that. Replacing the bit
with a mutex for all its users is a cleanup for net-next.

> - [Medium] When a session ends, the uplink's primary unicast MAC filter
>   is rebuilt for port_info->mac.perm_addr, not for netdev->dev_addr, and…

Right, and it is older than the series. ice_eswitch_release_env() has
added back the permanent address since commit
1a1c40df2e80 ("ice: set and release switchdev environment"). With a MAC
address set on the PF before a session the E810-C receives 0 of 20
frames to it after the session, with and without the series. The v6
message names it as not fixed.

> - [Low] The commit message does not say that this patch needs the earlier
>   patch in the series, "ice: stop the service task before the PF is…

Right, v6 says it.

> - [Low] In ice_vsi_sync_fltr(), the ICE_VSI_ESWITCH_UPLINK gate sits
>   after the uc/mc MAC-list sync, and ice_eswitch_resync_uplink() leaves…

Right. v6 drops a pending filter sync when a session starts. After a PF
reset of a session with one VF and the uplink down, v5 had 2 more MAC
rules on the uplink than without the series, and v6 has none.

> - [Low] A promiscuous VSI that already holds the DFLT Rx rule never has
>   VLAN pruning turned off.

For a promiscuous netdev ice_cfg_vlan_pruning() does not turn pruning
on, so it stays off as ice_eswitch_setup_env() left it. After a
promiscuous session the E810-C with the series receives unknown unicast
on a VLAN the PF is not a member of 20 of 20 times.

> - [Low] The new comment in ice_eswitch_disable_switchdev(), "after
>   is_running is cleared, so no rx mode change is lost", assumes…

Right for weakly ordered CPUs. v6 adds an smp_mb() before the
is_running test in ice_set_rx_mode(), paired with the
test_and_set_bit() in ice_eswitch_resync_uplink(). An x86 host has
not shown the difference.

The sashiko.dev review of this patch, which went to intel-wired-lan
only, raised one more point.

> - [High] ice: ice_vsi_sync_fltr() re-adds uplink MAC filters during
>   switchdev

Every session that starts with the uplink up does that since commit
44ba608db509 ("ice: do switchdev slow-path Rx using PF VSI"), through
the sync that ice_up() queues in ice_eswitch_setup_env(). On the E810-C
the uplink had 4 MAC rules during such a session, on base9 and on v6a
alike. This patch does not change it, and the v6 change above removes
the one case v5 had added.

