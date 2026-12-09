Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5F6606A684
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 10:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4RuZw1FR;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHTQgoI9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C684810FF;
	Wed,  9 Dec 2026 10:18:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YNLkns0hbecF; Wed,  9 Dec 2026 10:18:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC61081E4B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796811535;
	b=ANcqMqXLIfELFfBxZf+TX1RZ0YygnDJ6m95l8J5CdrIac/fndsGOVuLmeZHZLDdMfnAG
	 SRNCdFZyze2HeJHCQgNHuvqvVX0wp74aHz178rE8mB8GlUuRzESsP9fCRO8tjbvqkxwjv
	 T4cq3zKGTO/tP6vc9id7v1JwHul+HGJAnFDEim4z778RfLOSr7LLmR2RosiUyscHj7+qv
	 iNU9e5/ouYxIFr96fJW2i2OGz1g3+DQZzd7hfwV092AqZZu4tJFNR44FJMhLpGzwiNrBG
	 Z2KXc/6Wk1RhJMGNXSM6Ssilr1PTJuAIUrw/wvzIXKFf42qmGqPwzOACjyRUGZQlofw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796811535;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aqYPXCoO1yJehrQhUaZEwL1sHSYQG7sw6I4wvuCYYo8=;
	b=E0VEIBvtAA4O/hAMrviAAjiqvFAvYQEFcgQZZDdAUHIMTOl+qw7610q4yPFxvwqxKr3Y
	 sMAto/eJ7Zm0oUatqjKpknQSSLB0ReblriqpBwRrVRwXUyvsKD/6GO2760fAaABapvDIB
	 MK4brMexe2tytwNfkwHS3ty4pBZzyi5vNyXhGWcXD25tuApHiH9wdd+mi23bk6Q571Mec
	 G/5axQVj7By5u6+JSh4+sbVRhynjywv1ASVzhyovNyCEP6uPJ0sEbujrr8gBKYWkhJasU
	 QfPA6aKkv+B0SCY6TsVstDSsUveVYOMUOnr2ZK55fC7cjFnrtrg8Rflxx7LePRd59eQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHTQgoI9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796811535;
	bh=aqYPXCoO1yJehrQhUaZEwL1sHSYQG7sw6I4wvuCYYo8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=4RuZw1FRVqcsfwi8NBpU4/dUvWF1aIUlouj8HorsXxXULx9WtmI+D8zSxYpfJryie
	 nHxCRjTVxhzDhxxK6tk7h2p4lnGBCIPhEi9PaoiJxEdfBe6kjn3l47dbwYIYsXmV+w
	 /n1QBMxkVNTY9TQHF2SxLrTp46/tE/cPy1/SWL+g+jAkGbmU7dB33OhA+PFJDHS31o
	 /h7tsZhCRlndMDMx1D4Yf10SZnCvVyFI9hrHSvKfgUysWt2JNN4KYyIHFHqCG3vlXM
	 JeCiYxr4Nh1Ja7uIHdz6/dCQR7oQv+gBkYFjGDND48t8tk1XHTR3kGnAOK3Y7hach/
	 f2vf/4OoKoExQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CC61081E4B;
	Wed,  9 Dec 2026 10:18:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 85A8D9E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 10:18:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 773D081E4B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 10:18:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CwnRlPGDmniU for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 10:18:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74ADB810FF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=NHTQgoI9
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 74ADB810FF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 10:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796811533;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aqYPXCoO1yJehrQhUaZEwL1sHSYQG7sw6I4wvuCYYo8=;
 b=NHTQgoI9uQ2+Rg6W64hxW5+cx3W+rCG08FXtNYczpmPK6X+VChDDtZxA7sibYDgdmHBS13
 aNqZi9Ts/evkxvJBXB7tanEI1ct6pohwZYPYEulsLhMWXXi8swchzakk6bvMqX8/Gqid9Q
 VBEPlGTZko/hfczN3fbfvDdg9xPJ/zw=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-300-Tm9Nb2vWMGeKfUsjh72FzQ-1; Wed,
 9 Dec 2026 10:18:44 +0000
X-MC-Unique: Tm9Nb2vWMGeKfUsjh72FzQ-1
X-Mimecast-MFC-AGG-ID: Tm9Nb2vWMGeKfUsjh72FzQ_1796811522
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A08D9180A22C; Wed,  9 Dec 2026 10:18:41 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 53C4336A3C; Wed,  9 Dec 2026 10:18:37 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Alexander Nowlin <alexander.nowlin@intel.com>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org,
 Ivan Vecera <ivecera@redhat.com>
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
Date: Wed,  9 Dec 2026 11:18:28 +0100
Message-ID: <20261209101832.1108578-1-poros@redhat.com>
In-Reply-To: <20261202211046.3007751-1-poros@redhat.com>
References: <20261202211046.3007751-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: rOYQU6nyTcY1QemfdNbpgRAgvvJjmDrDnlIh_PP2nlc_1796811522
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

this series is marked Awaiting Upstream in the netdev patchwork and so
is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
[1], so neither is in the netdev queue any more.

Arkadiusz reviewed v1 of this one and Alexander tested it on
intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
reviewed all four patches of [1].

Could one of you ack them so they can go to net directly? If you are
fine with a series, please add a "pw-bot: under-review" line to the
ack in its thread, I cannot move the series back myself.

Thanks,
Petr

[1] https://lore.kernel.org/all/20261202071642.2527605-1-poros@redhat.com/

