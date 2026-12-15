Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76E5606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 11:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wd3dyF2j;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=zR8ouFhX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8724960685;
	Tue, 15 Dec 2026 11:08:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tFboq06VCncp; Tue, 15 Dec 2026 11:08:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39CA560645
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797332920;
	b=cOOMFeqDsWIWenIJZddttlKkTvDX3VsH0IF2X8ZVKXM6E7r5dQeHFNg3qqluY8d4Bqzw
	 QMbbA8+TelqgFp9N3SZjOerwGZh3mhNLGxEnv89+UIFPEzhNfNTfCyP16SOtkh+v+CBLn
	 4CHYzW5LiZItQoqxYRdTLUEno31qSatCj8Ti8tdyR2iMrOLFakblI4kcBcyewSB2fsdi7
	 6FICYA0kIDV9fQmB6EGsfmM5Tm6sakqsdDEbbAJtI1knR9CrfE2ZmHUnXULkp/1flZsyB
	 KpIUPNjM+5ZYZr2mDF/JkqWeQdPUKyqcs7XX9WbHsD2UhPZtnDzgZbq6HvhiZIQergA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797332920;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hsfYVVb1KMiUI5Vy1r/QI0lPEGaTL3ffWxzc4fNQF18=;
	b=TTJrFTYaZd50WzDmEmlapqqxptKcPBu3Ahq4cIkduWcufaQKeEHZQzxQSKMsmq47E8RK
	 Y8pOUP+rGgOyD+U8JOrIg6AJcOg8gygFutTzhrA7TAsf/OFr1ZlIOT/KfIc5bcRr7sfQj
	 ZRSsLM+BITM/0mCeNLKNChKVtBJK8Tck8k0WiI1y4AnmjQL0m0xNrdTahgIGWkyGb9K9B
	 gQDMcGYFsb6UY59UJTPpS2OncuHunY21h7bfHOvgeseZwYHMu7Nhy1MM5PQBQH3ZtMDLw
	 MUSoe675qw0gSQN+E6VJoq8phWl3NqwiKmDhChs/6K5hlAPV/CsJ7Ytwk7YdRtPMlsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797332920;
	bh=hsfYVVb1KMiUI5Vy1r/QI0lPEGaTL3ffWxzc4fNQF18=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wd3dyF2jPl7RKLTskszgz9HFLR2P18LuMBNtd0Ts+KLRvn8E5X/3jmRowCoDeveBe
	 oAdnPgiBmWgYX0kDbfH4RiRXpu4nqS+6DLnkcpLnrHKWdXtiHlwv/vf02wxe4LElKU
	 9z7h+MSEjwFOBRWU7O0Vra7+dqTsl3nulLWAxujVqFL8Qnry3PPFthZ6XkWGlPz5l9
	 y2yoMlCz1+KXIeu6XcPLK5RUvliZ+XmMuNv4UtmWfWtsXr6EhNFxfWVQBK2UloQAgy
	 LFiY7Rt0P4F6jmAENECYq53kpcgUEfYccVSBrxf/tWq4GVnLmY9TM+toEr7UiS8D8P
	 Fpa42QuVzf/yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39CA560645;
	Tue, 15 Dec 2026 11:08:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A3346364
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:08:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8924040368
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:08:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zFNt_nwxZ5Sj for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 11:08:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 54E1140363
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 15 Dec 2026 11:08:36 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=zR8ouFhX
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=802a3d23d=daniel.machon@microchip.com; receiver=<UNKNOWN> 
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 54E1140363
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 11:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797332926; x=1828868926;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=1sdVqwMppmg4W+WTKQmIlSxQgUwpNJSqwij64oyyCyA=;
 b=zR8ouFhXr3cjsmBQhh2I7JM8vftQZdaaUhJbbcS9lut6SpxQVPeQZZGk
 bY5/urL3Ae4avWQtZuTQ2ZcSeTIjHRrBkRnfLKMX+unF0iLekT6UzaQUw
 WnHjQ+jlfoeh3FLuFnSIWTC6kXO6E91bHftzZl1XySCwZ+4rOt1Slb14o
 RP1evjmD/JM5w+iz7ZG/PfxqP6lUwhC8ccbSVIkiOAX+KOzWY8lmM+VkY
 gIaadh6onEbXIfYurJc8VcL/nJR6bCUQdcUEvSbNqF4OyJHTL1AwBgHqL
 ZIwbzN4sevlMN67iy2jfoEdGg5q7KIemVT5U3w4BHXNbQKCH0Spp9Uetv w==;
X-CSE-ConnectionGUID: SWwYkNJpSJiNbrtXfX3wiA==
X-CSE-MsgGUID: u2WfkEN+RH+HJjZjkpY3dw==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; d="scan'208";a="67927066"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 15 Dec 2026 04:07:38 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 04:07:28 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 04:07:08 -0700
Date: Tue, 15 Dec 2026 12:07:08 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Fernando Fernandez Mancera <fmancera@suse.de>
CC: <netdev@vger.kernel.org>, <davem@davemloft.net>, <kuba@kernel.org>,
 <edumazet@kernel.org>, <pabeni@redhat.com>, <horms@kernel.org>, Chuck Lever
 <cel@kernel.org>, Allison Henderson <achender@kernel.org>, Andy Moreton
 <andy.moreton@amd.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 Nagamani PV <nagamani@linux.ibm.com>, Jason Gunthorpe <jgg@ziepe.ca>, "Leon
 Romanovsky" <leon@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Elad Nachman <eladv6@gmail.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, "Mark
 Bloch" <mbloch@nvidia.com>, Ido Schimmel <idosch@nvidia.com>, Petr Machata
 <petrm@nvidia.com>, Steen Hegelund <Steen.Hegelund@microchip.com>,
 <UNGLinuxDriver@microchip.com>, Jiri Pirko <jiri@resnulli.us>, Alex Austin
 <alex.austin@amd.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Arend van Spriel
 <arend.vanspriel@broadcom.com>, Miri Korenblit
 <miriam.rachel.korenblit@intel.com>, Keith Busch <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Alexandra Winter
 <wintera@linux.ibm.com>, Aswin Karuvally <aswin@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, "Varun
 Prakash" <varun@chelsio.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner
 <brauner@kernel.org>, Jan Kara <jack@suse.cz>, David Howells
 <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, "Trond
 Myklebust" <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Jeff
 Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga Kornievskaia
 <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
 <tom@talpey.com>, Willem de Bruijn <willemb@google.com>, Marek Lindner
 <marek.lindner@mailbox.org>, Simon Wunderlich <sw@simonwunderlich.de>,
 Antonio Quartulli <antonio@mandelbit.com>, Sven Eckelmann
 <sven@narfation.org>, Nikolay Aleksandrov <razor@blackwall.org>, "Pablo Neira
 Ayuso" <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter
 <phil@nwl.cc>, Mat Martineau <martineau@kernel.org>, Geliang Tang
 <geliang@kernel.org>, Julian Anastasov <ja@ssi.bg>, Jamal Hadi Salim
 <jhs@mojatatu.com>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "Xin
 Long" <lucien.xin@gmail.com>, "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li
 <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
 Wen Gu <guwen@linux.alibaba.com>, Jon Maloy <jmaloy@redhat.com>, "Tung Quang
 Nguyen" <tung.quang.nguyen@est.tech>, Steffen Klassert
 <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, Qingfang Deng
 <qingfang.deng@linux.dev>, Julian Braha <julianbraha@gmail.com>, "Ethan
 Nelson-Moore" <enelsonmoore@gmail.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, David Disseldorp <ddiss@suse.de>, Eric Biggers
 <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, Tim Fuechsel
 <t.fuechsel@gmx.de>, Martin KaFai Lau <martin.lau@kernel.org>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, Amery Hung <ameryhung@gmail.com>, Alyssa Ross
 <hi@alyssa.is>, <linux-rdma@vger.kernel.org>,
 <intel-wired-lan@lists.osuosl.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-net-drivers@amd.com>, <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-wireless@vger.kernel.org>, <brcm80211@lists.linux.dev>,
 <brcm80211-dev-list.pdl@broadcom.com>, <linux-nvme@lists.infradead.org>,
 <linux-s390@vger.kernel.org>, <linux-scsi@vger.kernel.org>,
 <target-devel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-afs@lists.infradead.org>, <linux-nfs@vger.kernel.org>,
 <b.a.t.m.a.n@lists.open-mesh.org>, <bridge@lists.linux.dev>,
 <netfilter-devel@vger.kernel.org>, <coreteam@netfilter.org>,
 <mptcp@lists.linux.dev>, <lvs-devel@vger.kernel.org>,
 <rds-devel@oss.oracle.com>, <linux-sctp@vger.kernel.org>,
 <tipc-discussion@lists.sourceforge.net>, <ipsec@lists.linux.dev>,
 <linux-security-module@vger.kernel.org>
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to
 decouple the IPv4 stack
Message-ID: <20261215110708.oos2kjh4jsl7okur@DEN-DL-M70577>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Historically, the IPv4 protocol has been linked to the core INET
> subsystem. Because shared infrastructure like the TCP/UDP engine,
> routing or INET hashtables live inside net/ipv4/, it has been impossible
> to compile a kernel with only IPv6 support.
> 
> This patch introduces the CONFIG_IPV4 Kconfig symbol, which is set to
> 'def_bool y' for now. This does not allow to completely disable the
> IPv4 stack yet but it lays the necessary build-system work for that
> goal.
> 
> In addition, multiple subsystems Kconfig symbols across networking
> features like tunnels, drivers and filesystems have been adjusted to
> depend on IPv4. Keep on mind that follow-up work is required to convert
> the Kconfig symbol to bool and remove the dependency on IPv4 where it
> makes sense.
> 
> Acked-by: Chuck Lever <cel@kernel.org>
> Acked-by: Allison Henderson <achender@kernel.org> # rds
> Acked-by: Andy Moreton <andy.moreton@amd.com> # sfc
> Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>  # mptcp
> Reviewed-by: Nagamani PV <nagamani@linux.ibm.com> # s390
> Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>

[..]

> --- a/drivers/net/ethernet/microchip/sparx5/Kconfig
> +++ b/drivers/net/ethernet/microchip/sparx5/Kconfig
> @@ -6,6 +6,7 @@ config SPARX5_SWITCH
>  	depends on ARCH_SPARX5 || ARCH_LAN969X || COMPILE_TEST
>  	depends on PTP_1588_CLOCK_OPTIONAL
>  	depends on BRIDGE || BRIDGE=n
> +	depends on IPV4 || !INET
>  	select PHYLINK
>  	select PHY_SPARX5_SERDES
>  	select RESET_CONTROLLER

Acked-by: Daniel Machon <daniel.machon@microchip.com>
