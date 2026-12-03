Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC792606A322
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 10:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6Z+lDsMP;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hefWpire
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8BDB940A4B;
	Thu,  3 Dec 2026 10:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bg-paVALwU9T; Thu,  3 Dec 2026 10:57:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A7D7E40A4A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796295450;
	b=XWpY4t4e0vdD2RQzYWBaQeYJKu4uEwM3tg+LVGH39RFO0Br7jCE7u4MVRKdSirfa6PBb
	 A0qrYLbTvdRU/HooUWeFpR0c3poSnT8ZGnpFx46ds/D8v6BRIH2iTxtXlF89JSRjAo9Fg
	 vIxCk2DTGL+sI8/GLDZ310hcgGfNmXJpKxODaAoheM1XUNLxeq3d14G/bl1j8jLfU0xgM
	 uPr4VUiayPDv420KMJ06HJT5Dx7IIYqBHeXwdqKNosZyhXOzg+gloweC5la9SZ1jGsPRF
	 w3yvdzyMupeCLJiDSJk8o7B7mg8Dpc/DLqaybbqlbMjIgY5Q0S6J1JEQp8+duWl7Y8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796295450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:From:In-Reply-To:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=727Jjeb7TkPaPZm1NeGcGhEnmqAidjtxyGn4RaKd8LA=;
	b=MuI9eRZCYOB/VMjrNY+M5VFY1+nO47NqipmPGoin7oSOiyeQqdMdCxvHbByRVeMibDn0
	 oO2Iz4MdjX/DPYTjFGUzX421amTKHO/ha+cWlfaJMsDy2IOsHZYg6D3yMHqJb83rYID6O
	 AXr29+kaJW9Qk/y/GL6OflZYUSB6ajXeZrCPWVEj1O+JXMrkvUnaLm/F+9rMccDfM1+C1
	 L8ZsvQdJunRzU0Z4N+Z9QXw3g1cgNQqISkg8ev9wikouW43eI4XsluyCEQw1m8yVWtgYI
	 S/BPdY9+mpBq4FVKEE0e+krwN7QIOF6ez6ZEcMlQ79WR2RNGEKCAFzZmfhYGIrj75ng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796295450;
	bh=727Jjeb7TkPaPZm1NeGcGhEnmqAidjtxyGn4RaKd8LA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6Z+lDsMPlLIPXSUaT+8uH4nvnHvUuAwp7efXylK7YwTteJO9txF3norrmSgTray1k
	 URZlVveOD/4zvf0Kn4nAeKuTKdhLNCYreJ7fosI6HfOpuGfjGzY3xGKSOtiQgKN0se
	 vUyXTtkHlaMpUWKBxGVHpWxkmasWgdcJeuQHGFXnTyx4MhMntlKU8upyC6GNLE9pJP
	 7QJgnlhSt+A6s+NP7j6h/zXYjc35+LUuRMT23WIcL1Eq6d92cKvil18Tb9d7KY4ocm
	 6iXeyaB4/QWeIupesMq50VXVa3yUmIofGgF9IDNdbiy2YBXlaJbCkPO8zqlxcvbQiq
	 sNEkYvBDBESoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A7D7E40A4A;
	Thu,  3 Dec 2026 10:57:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 264F196F
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:57:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0CCE5864B4
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ze17ai1zIdMh for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 10:57:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F295B86341
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=ivecera@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=hefWpire
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F295B86341
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 10:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796295446;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=727Jjeb7TkPaPZm1NeGcGhEnmqAidjtxyGn4RaKd8LA=;
 b=hefWpireiPl/d6v2v+286W/K0MHS7Hokg2kToyzMn/yovHsMoPwHpEEzSkJbCOyoURFaft
 WkxrpgCKyiCo9288fpLN1Tqi/URWCFcQ50CCpSn2wwL+sMgs/mP27d96OSmukWGeE+h0Qc
 uFbHSNyLAymj1GbqZpDUlgz6u4lJGd0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-646-06Bbc2J6NgqWzuh0_Ew3iQ-1; Thu,
 3 Dec 2026 10:57:22 +0000
X-MC-Unique: 06Bbc2J6NgqWzuh0_Ew3iQ-1
X-Mimecast-MFC-AGG-ID: 06Bbc2J6NgqWzuh0_Ew3iQ_1796295440
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CA1101865578; Thu,  3 Dec 2026 10:57:19 +0000 (UTC)
Received: from [100.91.101.41] (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D72CA1956088; Thu,  3 Dec 2026 10:57:13 +0000 (UTC)
Message-ID: <5d871f20-7cb9-4a11-9bd8-6901c896a1e1@redhat.com>
Date: Thu, 3 Dec 2026 11:57:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v7 4/4] ice: use a VLAN agnostic multicast promisc
 rule pair for PF VSIs
To: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Alice Michael <alice.michael@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>, Patryk Holda
 <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>,
 Aaron Ma <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
References: <20261202071642.2527605-1-poros@redhat.com>
 <20261202071642.2527605-5-poros@redhat.com>
From: Ivan Vecera <ivecera@redhat.com>
In-Reply-To: <20261202071642.2527605-5-poros@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: AKdWZBvkaMj5SEPA5cDjaZ19mCZOlrlggMxMpIVnaiQ_1796295440
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 08:16, Petr Oros wrote:
> An allmulticast or promiscuous PF VSI with VLANs is subscribed to
> multicast with an ICE_SW_LKUP_PROMISC_VLAN rule pair for every VID, and
> each rule takes an entry of the switch lookup table (FLU), which has 32K
> entries for all PFs of the device. A port of a vlan_filtering bridge is
> allmulticast, so a wide trunk (vid 2-4094) over several such ports
> overruns the table. Firmware then rejects Add Switch Rules with ENOSPC,
> the trunk of the last port is only partly installed, and the default VSI
> (DFLT) Rx rule fails to install when a port turns promiscuous:
> 
>    ice 0000:5c:00.1: Failed to set VSI 14 as the default forwarding
>                      VSI, error -5
>    ice 0000:5c:00.1 ens1f1: Error -5 setting default VSI 14 Rx rule
> 
> Subscribe PF VSIs with the VLAN agnostic pair (ICE_SW_LKUP_PROMISC, vid
> 0) only. Drop the per-VID handling from ice_vlan_rx_add_vid() and
> ice_vlan_rx_kill_vid(), and stop clearing the multicast rules in
> ice_eswitch_resync_uplink(), whose queued sync now reconciles them. The
> pair matches multicast on every VLAN. VLAN pruning still limits what it
> delivers to the VLANs of the VSI, and with pruning off, as for the DFLT
> holder, it delivers on every VLAN. The subscription now follows
> IFF_PROMISC and IFF_ALLMULTI in one place, so clearing allmulti no
> longer unsubscribes a promiscuous VSI unless another VSI holds the DFLT
> rule, and a failed DFLT install does not remove it. As before this
> patch, nothing retries a failed promisc step on its own. The service
> task skips a VSI that has only ICE_VSI_PROMISC_CHANGED set, so the retry
> comes with the next filter sync that an rx mode change or the end of a
> switchdev session starts. ice_set_promisc() adds the Rx and the Tx rule
> one at a time, so a rule left by an earlier failure does not keep the
> other one from being added.
> 
> A trusted VF that holds the DFLT rule no longer gets through it the
> multicast on VLANs the PF is not a member of, because the promisc recipe
> has a higher priority than the default one. It keeps what its own
> multicast promisc rules match.
> 
> The overrun was observed on a machine in real use, and the allmulti
> problem was found by the Sashiko review of v4. The overrun reproduces on
> an E810-C (FW 8.1.1, ICE COMMS package 1.3.55.0) without kernel changes:
> 
>    for p in $P0 $P2 $P3; do
>            ip link add br-$p type bridge vlan_filtering 1
>            ip link set br-$p up
>            ip link set $p master br-$p
>            bridge vlan add vid 2-4094 dev $p
>    done
>    ip link set br-$P0 promisc on
> 
> With the per-VID pairs a trunked port took 12292 FLU entries, the third
> bridge vlan add failed part way and the promisc on logged the errors
> above. With this patch a trunked port takes 4104 entries, all three
> trunks fit with 20387 of the 32768 entries free, and the DFLT rule
> installs. The FLU numbers come from a test-only debugfs file that issues
> Get Resource Allocation (AQ 0x0204). Also tested with multicast to
> joined and unjoined groups on member and non-member VLANs, with promisc
> and allmulti changed in every order, with VLANs added and removed while
> allmulticast, with a trusted promiscuous VF, and with the DFLT install
> made to fail by a test-only change. Also tested with a trusted VF in
> allmulticast over its VLANs while the PF was allmulticast, which still
> receives all of its multicast. No kernel selftests cover this.
> 
> Fixes: 1273f89578f2 ("ice: Fix broken IFF_ALLMULTI handling")
> Fixes: 43fbca02c2dd ("ice: fix lost multicast packets in promisc mode")
> Reviewed-by: Ivan Vecera <ivecera@redhat.com>
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v6:
> - No code changes. The message says that nothing retries a failed
>    promisc step on its own and what starts the retry (Sashiko review of
>    v5).
> 
> v6: https://lore.kernel.org/all/20261130132107.1177185-5-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261127085714.1207361-5-poros@redhat.com/
> v4: https://lore.kernel.org/all/20260708125755.706263-2-poros@redhat.com/
> v3: https://lore.kernel.org/all/20260701133601.2118382-2-poros@redhat.com/
> v2: https://lore.kernel.org/all/20260622113428.2565255-2-poros@redhat.com/
> v1: https://lore.kernel.org/all/89efbea9831175e6f57e9fe8557f7a0e48e050b7.1781786935.git.poros@redhat.com/
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

