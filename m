Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E312F606A33A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ge2X6q7q;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K0AmEqMM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C702160741;
	Mon, 30 Nov 2026 13:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iqDyS-jNZj_G; Mon, 30 Nov 2026 13:20:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B7DF6070F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796044855;
	b=NP+9QNOH9ZFREdB4yjLj6MzLJ1DXrNQNU/XoF+3+Vg2n5GO3jHjoHYm3Qte4H5rX0CyP
	 EKhya4Phbva337mDOuBRbhlLoSdTCxgO+pGK4a8Hn4xIo7Zxe+GDH5JloDqMPsa2AEbz+
	 SssUbCpeTVe9EYg3oTmF3DfeCSMnZ/J6zQQDh7Wph67CT11WYRNTZ+5e4SY8gF9EpnsmN
	 wpA5PDJ+U8gFoUoJzxwnHJ+PtL8d3rp8zR9wuZbTw5f2bML6jJXRvLD/50YSEiOZ8m9nK
	 CODWcYSeKAh0uecDhlQBPEUMPIdcgxMyp3z3TUMv0WG1aUMlO1IQLhYuzcTXwF3w7Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796044855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9kyzBrU2XnQAYGfb+jT0Ee4QesyA4rZXD6yQSpc+PeM=;
	b=YQht7eUVPuEjHvtpzobOTzDnwcK6AZumNp0IDuU4aDPqvuBtW88PzesTBydxIhlQL7Kx
	 szXN7+oYneoh5To0Ha9NXPsl4cuQRcyYmMVF32d6G86CwejIl7aFjc7w39NQdn8FFVuFw
	 760+w4+1QJXVRKQa0+EqHi6wYEwfkn9C4LP+DWhHMqPBPMd0oaOl6ox2kMCS28bX61klI
	 XXoBp5+AL/1rGmljYyWYMpMkThiFMc9gHsWvaiXJE67DBvU6mvKzX+pHr/rhHno1x5YOQ
	 ooBnLMzNOf0EkUC9vTQdytwEiXKUnw8QeZC6TqzKDdDCXbxeG9asGrD6weUrw2gB2eQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K0AmEqMM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796044855;
	bh=9kyzBrU2XnQAYGfb+jT0Ee4QesyA4rZXD6yQSpc+PeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ge2X6q7qBdukl02YExkmq2AmH0YzXbWiNi74oEMVjRWgSUTlgSfFhV06xQnDKm/dQ
	 ptznrrERKbmpLhZlcipCTPDWssE304KfzwFuXBYdqOZdOLQy2h1tNMy3BDezc8YdZl
	 ufU77+gBcwt6ecesiYorHcpbH9OyrlO4joOu8Oep2sQkAr+l9RCw6ll2OFs7Zp8S4f
	 SOl9GOdC1n5EQo9xqusCVlqMetc2NVsWP2P9O7EpRWNh8IqoxOI6MNP3p78t2zdtvF
	 KOo5uWBYLE10k9MQ0rDYeKBU6xl9QsdV0q8fVEHXVuZCmitOP1yMgQPXBbDG76CHaK
	 VayR3R/zdZrrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B7DF6070F;
	Mon, 30 Nov 2026 13:20:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D54BF712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BBBE26070F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MeCMgOs31Cuc for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:20:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E70CE60697
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=K0AmEqMM
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E70CE60697
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796044851;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9kyzBrU2XnQAYGfb+jT0Ee4QesyA4rZXD6yQSpc+PeM=;
 b=K0AmEqMMBcQEVczwMUBOPTlMHKmIzyvhD6kdEXvz1gT39/kMtbDIDHAwD8i44NvpoWT1jq
 OXfSEi/3vbEp3cpMyTJWcJyXfe7KFCHghP7kvZ65Cj4R9GPd9BEv3ufgZulsWAnHBP1vJ0
 BGiX2ZyMgMEktPqH9KMe5vtzmLUhjfE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-463-HB5dUyqDNh-Mb4zoK5eyvw-1; Mon,
 30 Nov 2026 13:20:46 +0000
X-MC-Unique: HB5dUyqDNh-Mb4zoK5eyvw-1
X-Mimecast-MFC-AGG-ID: HB5dUyqDNh-Mb4zoK5eyvw_1796044843
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9FEBE195D034; Mon, 30 Nov 2026 13:20:42 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 79225195608B; Mon, 30 Nov 2026 13:20:35 +0000 (UTC)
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
Subject: Re: [PATCH net v5 4/4] ice: use a VLAN agnostic multicast promisc
 rule pair for PF VSIs
Date: Mon, 30 Nov 2026 14:20:07 +0100
Message-ID: <20261130132009.1176908-4-poros@redhat.com>
In-Reply-To: <179585821237.3135.7178956472467266393@kernel.org>
References: <20261127085714.1207361-5-poros@redhat.com>
 <179585821237.3135.7178956472467266393@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: RiePi8EqXYVH9JcNjbLfArmKRdPlk7Ys8jDJjo-dwuo_1796044843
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 09:30:12 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [Medium] In ice_vsi_sync_fltr()
>   (drivers/net/ethernet/intel/ice/ice_main.c), the error paths rewritten…

Right, nothing retries a failed promisc step on its own, with or without
this patch. The service task has skipped a VSI that has only
ICE_VSI_PROMISC_CHANGED set since commit e94d44786693 ("ice: Implement
filter sync, NDO operations and bump version"), so the retry comes with
the next rx mode change. On the E810-C, with the DFLT install made to
fail by a test-only change, an address list change after the failure
installed the rule and unknown unicast arrived again, 20 of 20. The v6
message says this.

