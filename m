Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E59606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=obIfj9tk;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UBlqdVyq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D711360730;
	Mon, 30 Nov 2026 13:20:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TByOF1onIcG; Mon, 30 Nov 2026 13:20:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 442C860735
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796044839;
	b=hJEz9G5EoQfFixxRnZ3VH/mI9U691azsVvpnzNvSlAIqsL/IiLxITNhGppuUEi1MWSfg
	 v8thCn4iQiUoh5SMVOK4gNzgGJ5eRpT4UVwFXsFCQOD7GYU7YFIxoGA0mSah4byXQFCgf
	 Dd13oJUlf5PnSBOJZfNky0CzSWRxscWHQX4TC3NjZawMTdhQixdUH97VOjUKMf/R3Gb7o
	 ukI1X5Htc9gL++OA6mkp0KNkSE5ceiKDj4CL2FqxsWDZsCwEFWAmlzzdLtDnDPssq6Vjp
	 R7m/jUHaG99Kf7X8LtRn5B8VGCERfHgUQkImeXKLGgoyZNnZ9MIPLF+SU48BJUyTXPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796044839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T7EIljKJOuve1UeC4Uf6FlBZ93eW6Y6RKjh0VwMLjeU=;
	b=C2ASdAiKpuJjQFPE1lz80156cdZ5dNghrZbF1leuHx8M7l0A/rJBtu9IWn6L/T/TY4t7
	 tiRWMcgAtloLTAIooQWozY9Pym6NP5MlLg+XcVsBrq59Se45Yix0ZREw9i+Bi3XopQ6ow
	 vQPG0x0aeF8y6LqBpj+nsMCKNAQxU/p8trPsAC/N2cqCVxMMZGimB7MJtAcFI8oGRjvO4
	 U88t3S+1/w3K9kD6NVp35Oa+9evZS0y7YIq717yskXGRXnMFftVdLWFZjkOVJefVp/Q+n
	 1dXxjkw0FO5E3ZVzxlZ8sVqFJ7+ri1JbTIRM5MjPzLVOuPrJ+N2cvyCv290DQLwFVKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796044839;
	bh=T7EIljKJOuve1UeC4Uf6FlBZ93eW6Y6RKjh0VwMLjeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=obIfj9tk4uFm8YROisnbF2lcY0R318OWHtSRQwbFtKGJCVUWN/jFBZyDPZ09A8nBe
	 rReSp+LJ8mmplLoFY89Ave8vVIiTWoTIrcOoPnjFfd8W1Xd+EZsSYAUXRkgBY7stD8
	 ndpC133uNZxf/NXQnDH5D45G3yO5/C0lHCzriODZImhLqB/iXhi+jTs78qbnMRyDrc
	 j93sDaZEZjlMNQnAw9dkb9EkrUat6bD7Vcozf6E7cRiGHvfucu0RGrUUVuhR+12tne
	 X+rBfoidPXK/PZ4kYNttjlxC3XmCnuRbNPNTsiVg3Sm9dZMBRh2QiMnaK1Op8pAnBw
	 HQ8/8WnOMQj+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 442C860735;
	Mon, 30 Nov 2026 13:20:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C9ABD1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3DCEB40649
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 75AE1QogsLD6 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:20:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 68A5640645
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=UBlqdVyq
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 68A5640645
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796044837;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=T7EIljKJOuve1UeC4Uf6FlBZ93eW6Y6RKjh0VwMLjeU=;
 b=UBlqdVyqw9fqifnTHS3nm7WrJ7vD4t50o13tkKS2NNqvm983hBa9jrtIVzzYil7vLI5tcO
 pSamKzbkjJFzrAGjivRrYY1l2bq/SpRScKN6WRS2YaKGdZv3/MGVhGVO6XpfefdRyUkdGg
 sUvwe7FNnYEETgcKijgQjyTX2uq6eWQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-286-_C2B3JSHObSXnRGx1QJCIQ-1; Mon,
 30 Nov 2026 13:20:31 +0000
X-MC-Unique: _C2B3JSHObSXnRGx1QJCIQ-1
X-Mimecast-MFC-AGG-ID: _C2B3JSHObSXnRGx1QJCIQ_1796044828
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 88B9D195C241; Mon, 30 Nov 2026 13:20:27 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3BBBC1955F70; Mon, 30 Nov 2026 13:20:20 +0000 (UTC)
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
Subject: Re: [PATCH net v5 2/4] ice: do not leave switchdev mode while
 representors exist
Date: Mon, 30 Nov 2026 14:20:05 +0100
Message-ID: <20261130132009.1176908-2-poros@redhat.com>
In-Reply-To: <179585820824.3135.14448452752875011743@kernel.org>
References: <20261127085714.1207361-3-poros@redhat.com>
 <179585820824.3135.14448452752875011743@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: NcccGfmGKsupkjMt8PxspnWvSgW-ln7OtPUvhhpzSkw_1796044828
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

On Sat, 28 Nov 2026 09:30:08 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [Medium] The new `xa_empty(&pf->eswitch.reprs)` check in
>   ice_eswitch_mode_set() is protected only by the PF devlink lock, which…

Right. v6 checks pf->dyn_ports instead, which only changes under that
lock.

> - [Low] The commit message understates what this patch fixes.

Right. On the E810-C without the patch, devlink port del of the SF port
after the switch to legacy returned 0, the representor netdev stayed
registered, and KASAN reported a slab use after free in
devlink_nl_port_fill() when the port list was read. The v6 message
says so.

> - [Low] In ice_eswitch_mode_set(), the new
>   `!xa_empty(&pf->eswitch.reprs)` check (ice_eswitch.c:358) runs before…

Right. v6 checks only on the way to legacy. With an SF port and DCB on,
switchdev_inactive gets EINVAL "ice: Unknown eswitch mode" again, as
without the patch.

> - [Low] The new gate checks whether pf->eswitch.reprs is empty, not
>   whether SF ports exist.

v6 checks the SF ports. The failed xa_insert() in
ice_eswitch_update_repr() itself is older than the series, from commit
fff5cca345a6 ("ice: update representor when VSI is ready"), and is not
changed here.

pw-bot: cr

