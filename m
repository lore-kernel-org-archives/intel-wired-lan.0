Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E81B606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 09:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BiwYSNyN;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NYebH803
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC6E461031;
	Thu,  3 Dec 2026 09:51:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jv1kOG_nlJrQ; Thu,  3 Dec 2026 09:51:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 36DDD616D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796291494;
	b=Rf8Q8nVfTipqCV+l+nugvOGp6EDZioIts9PHygk1qob1QaEc85oBcVqAiruhJMyzFXiY
	 BrJWHdCbnAxfhRaLNUfl68lFn/g2539G7nyfRJooH+s9elinh9fuBrb+/hSgSD4huW/Jf
	 oaxOczrhP/oCo6Itzmjqf5B8TX2ndeVc5vaGZ5liwlHnJlGyyI1v6Uhvoie6YQSE73Bts
	 NNmv/2TFggJqidpOXGdq6UHy23IWFFy9z5aIo6F3a6HyHAOEvpWvTOP31zDSXsbap7nCH
	 pn0r0xqiiuB0ExYDOzkdXgLtGtMcoL2lM4DAi1VbbA4fHGSytBky7Z0kaqox8CATpNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796291494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tfF+pR69Xl6B1s3YJdx6m4hViNykdBKCW9iWnh1MR6E=;
	b=Q5ZF/HSEVsPCpx/PkOabOqORtxC1UPye4fQJGsk42rHWDacEZj2g1QuRuz2IKvamWMe1
	 7S3q+K0wjGjFixw4TueAFxd7cLYxE83RqA3qU8/1/s9Id/33hkZjD8x6l8z+YL/twHhpy
	 Va/tb8FHTRStY/LrTksIO/wFIMkyOEJrIjLiwZG2jbYJrqTebhHk3KJD3JINs8pN6thGw
	 CGk6mhp+ROSVLQgXuMeOUNYz06rCnNusHXXGXYDX6yyQP3Wh+tNQx8nZGfdt0rESKE2Rz
	 DiTgf9BC81YyPwzbjdWK7lGs8tQMZaLNg7gX6KrSoK3uGtHPE7guBV/EpI3blHkuKOg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796291494;
	bh=tfF+pR69Xl6B1s3YJdx6m4hViNykdBKCW9iWnh1MR6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BiwYSNyNBioQByvI11vSgePdAhRBsqaAczb0F+sX6XVWrSkNolcn8CYTm/IbL9KfX
	 KEin8V9NEMJClUHsQwvN9yLYhsytc+6QHhySzyC5tvPb8GjuXWnEfK0gBqX2RTwOO9
	 /5uY4+UZs+oCE0tDT2K72r30vyUc1cxQcGZ01geLYTp+aw1Q4DpFT+Ye1z7qY1hmHO
	 HHuDrBeJ09tsdiRKjFzfBbig6LPKXNkYfmYNczJNageaZKPh8OqKL/PrgVn2a84zHI
	 4NlUtBM5ZHfDM+zIokgTQ5ZIgkVHRW/FI1aE2fushGdzUzPYPMzXwqaDsZ3Z7WZuQZ
	 Y1+bh8GxFew6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36DDD616D7;
	Thu,  3 Dec 2026 09:51:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8E373DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 09:51:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA6CA85E35
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 09:51:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p4yu82wFI1YB for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 09:51:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4FD0785E21
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=NYebH803
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4FD0785E21
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 09:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796291491;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tfF+pR69Xl6B1s3YJdx6m4hViNykdBKCW9iWnh1MR6E=;
 b=NYebH803JptzsLv3kcuFoYVnDwcRVqjWiAx0agHjgtMk5/cCT1U0GY7K+p/5n/pWD5ZaWP
 US4rvw139USQx+jEZby61KkYEI2m3jVdVqjuFwm7A2OOHnWTMPF+5SWhkJi0f7Q8bLx0jw
 pUkS/6OA5dk9sk7kZiqkIh7n2OpoPQo=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-656-PUa0cjICO0ypiqsigicBgA-1; Thu,
 3 Dec 2026 09:51:23 +0000
X-MC-Unique: PUa0cjICO0ypiqsigicBgA-1
X-Mimecast-MFC-AGG-ID: PUa0cjICO0ypiqsigicBgA_1796291480
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 55B7B1889B47; Thu,  3 Dec 2026 09:51:19 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0CFA730000E8; Thu,  3 Dec 2026 09:51:11 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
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
 Aaron Ma <aaron.ma@canonical.com>
Subject: Re: [PATCH net v7 3/4] ice: resync uplink filters after a switchdev
 session
Date: Thu,  3 Dec 2026 10:51:08 +0100
Message-ID: <20261203095109.3289229-1-poros@redhat.com>
In-Reply-To: <179628491749.3146.14362879400914207891@kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-4-poros@redhat.com>
 <179628491749.3146.14362879400914207891@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: LxUJfmtzeZWnVI2wwbpXhpl425roGbxEmwm-EnZKoBE_1796291480
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 03, 2026 at 08:01:57AM +0000, Sashiko wrote:
> Would a per-VSI mutex around the filter and promisc state give the same
> exclusion, with proper acquire/release semantics?

No, it would give none. The state the two new sections touch is the state
ice_vsi_sync_fltr(), ice_vlan_rx_add_vid() and ice_vlan_rx_kill_vid()
already touch under ICE_CFG_BUSY in vsi->state. A fresh mutex taken only
by the eswitch paths would not exclude any of them and the handoff would
stop working, so all of them would have to be converted at once.

ICE_CFG_BUSY also cannot just become a mutex. ice_reset_subtask(),
ice_watchdog_subtask() and ice_update_vsi_stats() only test_bit() it to
decide whether to skip a pass, so it would first have to be split into a
lock and a separate "reconfiguration in flight" flag, across vsi->state
and pf->state both.

That is a driver wide cleanup, and this is a fix for net with four Fixes
tags reaching back to 1a1c40df2e80 ("ice: set and release switchdev
environment") from 2021, headed for stable. The review found no concrete
deadlock among the current holders, so there is nothing incorrect here to
fix, and using the serialization the driver already has is what keeps the
backport small.

> This version had to switch ice_vsi_sync_fltr() to clear_bit_unlock(),
> but other holders of the same bit still release it with a plain
> clear_bit():

Fair, and pre-existing. Both VLAN ndos write current_netdev_flags and
reprogram promisc rules in their section and release with plain
clear_bit(), which is already weak against ice_vsi_sync_fltr() without
this series. v7 tightened the one release the handoff depends on and left
the rest alone on purpose. I will send the ndos, and the full conversion
if people want it, for net-next.

Thanks,
Petr

