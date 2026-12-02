Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5069606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 07:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AXT6Ps/7;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gohdG8yx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F82680F41;
	Wed,  2 Dec 2026 07:15:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RBDgRDMRcMOa; Wed,  2 Dec 2026 07:15:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0DFA980F24
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796195758;
	b=OZsj6hc6MdXKyEokTkGsNYMg8WIVxJyXDm909c5azQqHhE9zfBqXqxzkX3gqxEceVCvG
	 uTPN6APUWUwu+4p3fX+YqJBe8Budm/2UbTOzu9N3MCN6uaaEYzq8CT1Zs4SacS6RqHSpl
	 TYu/eJd9RGygXRRIsWwaM4+uchfZpmyfmo1iqaykDcDPXIkKZ4ccqr4lsHAUgfDZrNKOi
	 WHmAQ/nH27lHJruGtllYH2BTFS3hCXRBW4ZfJ0nnzHVjY8p+Kx6vidvYo8EESXqif9e4V
	 ZftLJ/iGNOupQ6rj4GmRUNjEBmHE6OCJ9MKYyxMC5+oKAx5HOLWy4xEJfPjEpB7t3gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=l2gR8ZQu55giXFamKToHvtkk2nuPVOYIp/hW+uxhKJQ=;
	b=ZK1X6BtkF5uNJ//gjf3Id86PjmtVvQRvMSqq2KVrrGXWn0cYnVxvug2CHhLWd26GR/lj
	 eMtbMZJEYD+oymwfKnTHKt5YggF83OYn5PMJ2htSvemYaVJk0U0UBhHLbKXgsBa6Eiwr9
	 91EbWefDdCKyL2Ilvp3Quqim0Cldd66vzJ0+vNE9tgQJtjdESzvpmojCd3F0IIUyTHuyu
	 R0uFgDqFUb7I9slsHxTub9NT+kRvTrwNMiLseLIZkWuHrkZCtn5bmJMnjk5F6gCBVbdq4
	 4n0jsaDqWzrLpJ7IqzrCr6hWK/1JpvCdriTC0wJ57vW/Yct5ymNvKcjFqbNc5U4oY7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gohdG8yx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796195758;
	bh=l2gR8ZQu55giXFamKToHvtkk2nuPVOYIp/hW+uxhKJQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AXT6Ps/73tVnMDx4ExA/s7ZU2bsltBnoVMD7/tZF9yJtzlsFqZrfcgXS/xp4NRLNe
	 LyVaiXvm6YFG5Oi2N8FU1/48SdoRbULYJurwt1hBXvT9H2DG0MT4LN0ZW2b3ssmsTI
	 gs2iwZjmX/v6160UIzVFesp718QiIoXNEwE0ZrQ/lnfyXX9333434vgc4DeVFh1slG
	 Mby6ryYpvL+ktpvsLk5q1iw2MgbCgx6hzOW1bpJkruXFO28kZWEGuyorGBFJYuPS6R
	 FZbFuFcPBDsXkyccBgCmd72oN+HuMR0LderBsafps7iBMrauXdCh/AMtZMThKnpWe6
	 bysD04Uv6jvxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0DFA980F24;
	Wed,  2 Dec 2026 07:15:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D36F427
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:15:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 437B880F32
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:15:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYtd59Rcl11u for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 07:15:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6AC9480F24
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=gohdG8yx
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6AC9480F24
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 07:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796195755;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l2gR8ZQu55giXFamKToHvtkk2nuPVOYIp/hW+uxhKJQ=;
 b=gohdG8yxyCYzYdGxgv9Dt/WDtL+u93fvTKOiBC6xRlhY+JCjSaurCm2q8z16aRsIwK1SFg
 K/oRlQd8lDYDn9oUfGaslw68z//apCOCMh/TJxL+HEeyF6zIClaoxulnqN/MyeTdc2MKuL
 ATKxVm1Jg8+MZsByfAtNQD6/UMafwdY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-622-MxfqR2V6N6uAej8ExkgnIQ-1; Wed,
 2 Dec 2026 07:15:47 +0000
X-MC-Unique: MxfqR2V6N6uAej8ExkgnIQ-1
X-Mimecast-MFC-AGG-ID: MxfqR2V6N6uAej8ExkgnIQ_1796195742
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2FD30191AABD; Wed,  2 Dec 2026 07:15:30 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 599627DA; Wed,  2 Dec 2026 07:15:23 +0000 (UTC)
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
Subject: Re: [PATCH net v6 3/4] ice: resync uplink filters after a switchdev
 session
Date: Wed,  2 Dec 2026 08:15:09 +0100
Message-ID: <20261202071511.2527220-2-poros@redhat.com>
In-Reply-To: <179613138433.3146.6653712043000778587@kernel.org>
References: <20261130132107.1177185-4-poros@redhat.com>
 <179613138433.3146.6653712043000778587@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: stiBwdW_9iKKpoIKeHrOtCAV4YRenRnWbpSSK5z9h-M_1796195742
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

On Tue, 01 Dec 2026 13:23:04 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [Medium] The patch adds two new open-coded locks that poll a bit flag:
>   `while (test_and_set_bit(ICE_CFG_BUSY, uplink_vsi->state))…

Right, the bit is what ice_vsi_sync_fltr() and the VLAN ndos already use
to exclude each other, a mutex for all of its users is a cleanup for
net-next. v7 makes the release symmetric, ice_vsi_sync_fltr() uses
clear_bit_unlock() now, like the new sections, so the stores it makes in
its section are ordered before the next one takes the bit. The
current_netdev_flags write that the review quotes is gone in patch 4, as
the review itself notes.

> - [Low] The patch adds a lockless store-buffering protocol on
>   pf->eswitch.is_running.

Right, v7 uses READ_ONCE() and WRITE_ONCE() for the is_running accesses.

