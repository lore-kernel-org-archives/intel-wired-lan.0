Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C29606A335
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VH9QpXwn;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CHACQVja
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 15C6D80F27;
	Fri, 11 Dec 2026 09:43:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wX1ZUrxbH5ap; Fri, 11 Dec 2026 09:43:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 917B280ECC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796982231;
	b=s/Bpe7ADVcdLdwXkamtjVoVh4TgskJBmLr6EjjeO3rmHdiC44VEa0bGxXouClU6PGv0p
	 UqRAmfJVrtzUhoMqTMbbMZvelmuLigp0TDzF+Xez6SdRfbbLWy29JRjM8ekoVCHp3cGDw
	 JGdRenzYM+DvQZ9KCp7T+fctZdzsxjw/YxG+0D4n6BTYIzfOg5XiErwLuM7Cw03ddz9LY
	 tvQsTeRzfaJQ517c7asWiIVUilNE5Nx43n3lKmV8Cd/5YRHVqSCQK+PHwEmWtVRuhyhFK
	 wWr8lGBGVM9Z4h8v3ttCfm3SzKng8Nuo1NuT24GcyoU3eG2g0rr0nIyn78Ukknop2Lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982231;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AWUr7gEi1Nec2js6q1T30IMCpmZ4HCTukwgjJXkCBfg=;
	b=EG4LN6Fd6bGn0tLEoJlzD3tMAcnrUpdxFv352bqTA5k6KgkoONwXihcfc2H1Ea3IydcT
	 X4qMLTogW9JUCqZckNMDz4OITe66MsjxUDCqgqYzalkDYnRQwWyH1JsvALvjwqAgJvY/4
	 EeRBy1eR9Zhy75WxKk9HeztMEGN4Ur/Dh6dR/zxcVrv+7pvopgr2QfGeQDG+unnYmISG5
	 2rCJHZcQ5id5ygtVDTrnXd63Zs4n0s2nfDCcWoI0euiEk35edAYyLEHHq2rv2yiWqgrR9
	 UgxAV5gOCpdcUh8bw1b5rVegUmw63fYkwvIR8VjTSTCduo+gfopKlu3YS7SFne6N2Rg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796982231;
	bh=AWUr7gEi1Nec2js6q1T30IMCpmZ4HCTukwgjJXkCBfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VH9QpXwnABFDtH+TLoM1kVP3v0pXTfnFBihHvAlf/nVja5ti0OeSre5onS0sbXUpD
	 vaQ6r3F19v2nkyuPSyTLTfxOZdvNPwchrFRZpxBKZt94vYgOH169aoU/j8ed0sAaYs
	 7BGIRJVSvkqPH4iFo4jHQPMwDY/bC1N1NQV+PGZjEQlFABNF+tFhFB/8sCMZYCy7nD
	 rOKjdPX6fs9PKckVRqvDRgMyY9phaTl2cyqLtfI/fnR97SGDu0mkO49kV06fl0lvjS
	 cb99LLorKsYAoz7YPYaGdzMY4LuXG91bbLkU1JnTlnWg2pg2sLSCaKa8UC0swdWCoo
	 dFsjyPY6pAgYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 917B280ECC;
	Fri, 11 Dec 2026 09:43:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CFAE525E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4C0C40180
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xEZA1tBWZofp for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3DF73400BD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=CHACQVja
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3DF73400BD
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 09:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796982228;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=AWUr7gEi1Nec2js6q1T30IMCpmZ4HCTukwgjJXkCBfg=;
 b=CHACQVjaY9b0oJ0MLnWRjukYzLnnAlj9YMsKG3h0sgs5wyEHQUjQ9nGpEFqRndJ4TZJN9d
 5+r2MDAOM7y3rQ1sqELLyauTRyON+ErH9fbKxWKxZtraPlFR5tmsOIaW1eRBq+vpfBjbCT
 N6X6AtWZ0JNO+aR4uVqO4A4fX3e78rw=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-627--d-Jvev6NcyPK84p6M0wJA-1; Fri,
 11 Dec 2026 09:43:40 +0000
X-MC-Unique: -d-Jvev6NcyPK84p6M0wJA-1
X-Mimecast-MFC-AGG-ID: -d-Jvev6NcyPK84p6M0wJA_1796982218
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 468A31800471; Fri, 11 Dec 2026 09:43:37 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.tpbc.com
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B3BD21800286; Fri, 11 Dec 2026 09:43:29 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org,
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
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc and
 switchdev
Date: Fri, 11 Dec 2026 10:43:05 +0100
Message-ID: <20261211094307.2208035-1-poros@redhat.com>
In-Reply-To: <20261202071642.2527605-1-poros@redhat.com>
References: <20261202071642.2527605-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: svSm2WIWcmS52owhoRQbjMkDeki55w2T1YtJQHqprt0_1796982218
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Przemek, Tony,

this series is marked Awaiting Upstream in the netdev patchwork. Could
one of you ack it here with a "pw-bot: under-review" line, so it can go
to net?

Thanks,
Petr

