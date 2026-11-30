Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402D3606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iLV5OTH7;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KtfNhs7U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AB5B60697;
	Mon, 30 Nov 2026 13:20:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qUsEqkslfEb3; Mon, 30 Nov 2026 13:20:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 759156070F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796044834;
	b=eYdQfYgAApIvOZ6xwk9Wr2UPR041hKvcPCmmmn9+pdg1faEuwwUX/m20dD8o3m+WJ33P
	 ipueIOvvEt9nx0c0E92PvIy3wEFKvi5BYpx00CjO76fo7ekJAMdAoJGCEU6fCwP7LHpIm
	 PheTr3w1SPJsF+ksEttYhQCHKNX21e9wRF/RQM8iJpVxnzGrc1bb03Hz1gK3kC4pBlCuO
	 SNKg2SrOkLcLhDb5fWXnmW6Ppalv+snQ7WT9If2/ABYHY0A4Gd2xhws7MgK4wzhbx/ZER
	 fuKhwmnyXMzB0ucT2rHttrKVWJwsD4SfUCgMNZajq/2/X+KjeF44ZYGwsWg6SSGzhWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796044834;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1yyj1rDXyfprRwM10lykBit28gmkg+wPa48A93NQKO0=;
	b=cI6bl2060Bnsu7TzGir701CCwytARLFUoTOqK8j90/wWRlNIcTA9F6/GRQsgMoEf0pMK
	 /ZbIaN5fqrhyCUcCoBSRxaUclTr5DGdSP/iGY28LJ0gfGbryxxo9fYnV5k7be26FJ0pnP
	 swTQdzLRHnlcDvncZ3It+CXV3KZRLRjiElk8ARFHzuM/T7NX0w8h72JRy0GGHTaU9ScEm
	 OZnM5M1ekBFEghWmnD7w8iJXYAN+3CO18GzaJtXC+N9b7fBGe0sewMDDSRrldJvsfIdK2
	 s5x4+Bvk+i2azGDvmzWxolc7tGt7AjyMZmoPL6VUD5hPKlL5v4VoTjamNq3GSHWa8/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796044834;
	bh=1yyj1rDXyfprRwM10lykBit28gmkg+wPa48A93NQKO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iLV5OTH7COcJQNzfgi88PgZojQ1wZyCevhz7g80KgHqGzUEjopnSV9xvSPWQ4g4Qq
	 iJ7vhTHyGYrgDYn/vqfc0N7CQhaqjKdQE9+b/TWW9VADvwL+0C0u/HtSlavtuyciCW
	 jVUa04zVMQrEwltAQNc6kgqdzKgre7citr4KJj31hyFlr1m83crXGAHbrxvIeNX2B6
	 UedB9en8ryF5uR0fnH61t7XnP9upv/ixS6aORw8xNb90h/KehHT5WY4YDivTk/AE4Z
	 y4OwoUzJN+rp6ccsy3zL0lD/yC4XnugvsXQ0oOEqfUVvnbHy5RXiux04xPI9IUo2rL
	 7f+rWs9Tp7YTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 759156070F;
	Mon, 30 Nov 2026 13:20:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EA45712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40A4B401E0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hukPG0Qto37M for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:20:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 14DD340180
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=KtfNhs7U
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 14DD340180
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796044829;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1yyj1rDXyfprRwM10lykBit28gmkg+wPa48A93NQKO0=;
 b=KtfNhs7UmPu9f9kCSxdyG8hmZlfvQ4FCFWgVrFc4O97w0lbc3jarKFFYZmSx0lV0j0nl9L
 CdKbSYzo0jAAn7t0SIGB+q/IE1lRoGqXmNzgKvEy5oLTXgJ9so62IINaNWCpLGqXZoMoD3
 Zf0FazxzRdH2PX8lo72qQ1dK4yPBRYo=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-590-7VdGvDIFO9S3rlkwv6FbFA-1; Mon,
 30 Nov 2026 13:20:23 +0000
X-MC-Unique: 7VdGvDIFO9S3rlkwv6FbFA-1
X-Mimecast-MFC-AGG-ID: 7VdGvDIFO9S3rlkwv6FbFA_1796044820
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CC61E195399F; Mon, 30 Nov 2026 13:20:19 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 04C6E1956086; Mon, 30 Nov 2026 13:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net v5 1/4] ice: stop the service task before the PF is
 unloaded
Date: Mon, 30 Nov 2026 14:20:04 +0100
Message-ID: <20261130132009.1176908-1-poros@redhat.com>
In-Reply-To: <179585820637.3135.16053674648760900756@kernel.org>
References: <20261127085714.1207361-2-poros@redhat.com>
 <179585820637.3135.16053674648760900756@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: roUwP_cqlZG-4EI3stMRG5pnQ5hqbemnT4ty1g58fqA_1796044820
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

On Sat, 28 Nov 2026 09:30:06 +0000, netdev-bot+sashiko@kernel.org wrote:

> - [High] The patch moves the early ice_service_task_stop() only in
>   ice_remove().

Right, ice_devlink_reinit_down() and the error path of ice_probe() also
tear the PF down before their only stop. Both did so before commit
8a37f9e2ff40 ("ice: move ice_deinit_dev() to the end of deinit paths"),
the reinit since commit
41cc4e53934c ("ice: Remove and readd netdev during devlink reload").
This patch only puts the stop back where ice_remove() had it, and the
v6 message says so.

> - [High] The patch handles the "last run re-arms the service timer after
>   the stop, and the timer fires after the PF is freed" race only in the…

Right, a path that stops only once can still be left with an armed
timer, and those paths are older too. In ice_remove() the stop in
ice_deinit_dev() deletes it. With the 12 s test delay from the commit
message the E810-C without this patch faulted in call_timer_fn() after
rmmod, and with it rmmod took 12.0 s and KASAN reported nothing.

> - [Medium] The early ice_service_task_stop() in ice_remove()
>   (ice_main.c:5390) does not stop the service work from being queued…

Right, and that window is as old as ICE_SERVICE_DIS, commit 8d81fa55bac0
("ice: Introduce SERVICE_DIS flag and service routine functions").
Before commit 8a37f9e2ff40 ice_remove() stopped at the same place with
the same window. It is not changed here.

