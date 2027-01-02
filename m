Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38B2606A688
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 13:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FQ3oujwl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xF4IV/wr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 98D48807A3;
	Sat,  2 Jan 2027 13:32:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nEAxuWvtu-Q6; Sat,  2 Jan 2027 13:32:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B331D8083A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798896772;
	b=Qj2J8hz0b7jDe5JTNDckhAFlT00x+QUtsH7HxbN+8HHBSEJjxlwJgHSLibfyu4LDsMku
	 bBIq8qz7stTDIweml71YNG6tMipvJvEkhY2gCXCeqC8M8Egpm2hlC/P7BKQsWErF2p0qX
	 vW4HJx2rx4MabJInWsPYklUMtMDEaUoI1LZmI9voeaZpfVgPMDQKne2UDWn7IAZGJJ1qH
	 MQGi7MNRkKG7fjJXFbxufDY2g6lJqGOphWU+DTgRiixLRbLxAL25xRCufhyNUo1QKUoLF
	 EprxYNQBuGh1E65FPAw0zqzd8EVrmhZ/ABd3Xhk9TVJwo7cSwNw+A8QkhWG4NC6zX8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798896772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
	b=RPDnIHX1dvJFV+56Dhh+y3PpgOK4dPccgsliJy8z3PODw+J4++CbWa/1dPcBkTgh3ZvP
	 sjQycnodFqfeEjELayoFHcr7qtwDzTL9SpKnvEqpEzlWOmESwA1zq7VI7ZbOnqhlmwDeq
	 bjlF5uw8oNHvUg/jdzsu2TsIW/xsG9WjtuUYBBrnpho5jg9rXEK4G8k/B0lB/tFBBhqnK
	 58u/escwfYKD8CHcTbGiJL7ZwT7SeroCXHVZOAqcaKFVCEHOnvQgggKgVMlaglRW36F0R
	 jFqTmaW4+Bvqw4Z3UJm27NhkjoIlhqVjnS0nPC21v5fee9Fh6mr4anImNlAH60weV2A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798896772;
	bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FQ3oujwlJcbmzEBm+nw6Sx2h6CI+NK7wyvtXR6s98Cl1IkAzlinlLBPXrd2c+PThs
	 DMAxSYSXR00XOkIgpV6R9M6219On4itCBgxC6mT8r9+mgMbNrSpueZcloJEZSQJAOc
	 8vYC0ywMIJF7eVLP7uX/XPxR0fXDkohOsaaqXq5MttStzcKu+kp0RcB+Fj9g9OOSQj
	 f9BE1vsFpEkgyYYs4JA7q0lpwsTxjsXXnQ/CU6J1jaMltFG3y1ABR+miYsXo0aJM5p
	 uyxl3dkWXZLXBNOrw3jb4Ea7RlGFPM+JnJaYa/G8qq3XZ3H9pvFeE2GdTOxvNf3WwI
	 SEv/mQky2sqUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B331D8083A;
	Sat,  2 Jan 2027 13:32:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C2DB2DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 13:32:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4215F40624
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 13:32:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sUHpEsvlWSbd for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 13:32:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 039DF405B0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xF4IV/wr
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 039DF405B0
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 13:32:48 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-483d290f398so4434228fac.2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 02 Jan 2027 05:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896767; x=1799501567; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
 b=xF4IV/wrC41EdMjxwvODnN9sxOL4bcLZX0jbxf+/jvYtpZJ2VZumEDJeMk67lKA+gC
 XTxLB84gOfT9M6Onl0q3d4JpaBgVbw5S8ke2SPHpCyrONF3mkDaB0wPPiB9WBdGt/Z+v
 3Iw2Y1KiJb70uhUu1K93eMgPEWgq7ZzjDTCw1p2Kr5DEiiS9nn05hwMRRgn0G0V1M6DE
 jYdShTb2TJLo6ofNrXj7l3gV/PL6n/be+KMvK2QbQyVj/fK7Kn177qsV8HffRummFh4M
 S6nPthBFDml5fjx4PgFFMVn0aX6LeREziMcRsML9/c1uvKBojz56U0/C6Zacbu76ex/x
 vPUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896767; x=1799501567;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=27hoH4Ebsd/QmMuzvP4dFV7ErXWZ+wwWLVX2u6BqKOI=;
 b=NBc6sVZfkcZODIXwRs7uN0MkH/p3dSTi3dD8EUAd/RlWPyC74BaobASGA+VCsK71FY
 pHympIqTBLKi1baMRC9yz7ZcoHaRL2N5piSFzBueR8gOUh4Xbp231dnjOq7IJGkIhmbs
 HjjMay96+GmQ707yTE6GAzRZkuYdgvoKJL2NKs/FX2LttY43OtvsaHS8LHp0zOAxaYfg
 B7Xv0NLofAfsOYUQcQN3eL97+uX9QBgoVneiYCi4m6nzSzMOCPxOFEU6OnxaVUW9h9Bh
 YWJKzWIpJoLKTEnoGvGJZt8kw1z/IVVqYEWgTRSoJTjOacXgqObXpdNeZIaDoU6BtvrQ
 87rg==
X-Gm-Message-State: AB4q+uGRzmCp7Y8eJyGaohEsrmzDRJFryKrNY82F3/KJxMy3qtHdXSxO
 vM5sS7QD3pbivLLdDCs+MNmFAqG+cNoVBOF7gU7ENRJj9WGsPiHLec+vwNFEmI34TkX0+7KyY/t
 BmHCQlHUd2dcaQKgEBVYrt1X7395hKXg=
X-Gm-Gg: AZFdTZdgqFZSY+s4OZmV04OZuJFZElzJacRymbISt/qGnU4dZubzDdO8pQexOR3qtYv
 vdkRvgpSzZj66MNiU4EYnstDk1ySEiVxsm65DMbfuoMHCQi1vmNR1J0O7w+x+AxUelintcIfDVX
 9hcK1kt5sfMurqqFAhYP09nHfPA64qWYXdGE1P615jqtv9NsV7JH0wnzp7A8pw6fnJBmxo30hN1
 2GGsrQ3aNaZ87Dpud4C5Wdpd+MFxJxc1cDqHgTxe5Xaj+Fsqo2qjq8uyfXUs9UgbDLFsEvs7V0F
 Gw0IvAeaTgTS3oY2N4lj4YOPoLBLgsjYtVBa00Bbpo86wvlAcg5XCLc0C5Bf5dj6Kp91PsEZqtZ
 7owlfQScOpgsCNJslE/vndnAV+ROzbhDa6l/FahQ2i0fCZMxpPxMW8qDfEUMbr5jaSOk24T+fk3
 d6IfAo11wsFh0SmgA17UcV1ZdAWmaO2RvBgTJXETJ2EmgRfqkcleh91HCfa8J/YLeWbt7HLpM=
X-Received: by 2002:a05:6870:478d:b0:4c8:1104:d1f4 with SMTP id
 586e51a60fabf-51a783e0013mr31192186fac.44.1798896766681; Sat, 02 Jan 2027
 05:32:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-4-kerneljasonxing@gmail.com>
 <sashiko-outbox-295152@kernel.org>
In-Reply-To: <sashiko-outbox-295152@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sat, 2 Jan 2027 21:32:09 +0800
X-Gm-Features: Aa3M54o32S4cnrDQwuY3udtYBD4HRraAGP-77YtzSSxWehVRpnsMYCRpopgNAXw
Message-ID: <CAL+tcoCGEFfFgb2ex-PS4v_5gyWJC+zrfsWK5g_rer=2Wcsfjw@mail.gmail.com>
Subject: Re: [PATCH net 3/4] igc: convert RX hardware timestamps in NAPI to
 fix UAF and pointer leaks
To: sashiko-reviews@lists.linux.dev, Willem de Bruijn <willemb@google.com>, 
 David Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, "Nguyen,
 Anthony L" <anthony.l.nguyen@intel.com>, 
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, jacob.e.keller@intel.com,
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, dima.ruinskiy@intel.com, 
 Kuniyuki Iwashima <kuniyu@google.com>,
 Richard Cochran <richardcochran@gmail.com>, 
 Gerhard Engleder <gerhard@engleder-embedded.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev <netdev@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ maintainers && netdev ML

On Sat, Jan 2, 2027 at 11:26=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] igc: data race on adapter->link_speed in igc_ptp_rx_hwtstamp()
> --
>
> commit 0432ae97b344cdcba75f38973e7585ff95621835
> Author: Jason Xing <kerneljasonxing@gmail.com>
>
> igc: convert RX hardware timestamps in NAPI to fix UAF and pointer leaks
>
> This commit converts inline RX hardware timestamps (timer0 and timer1)
> directly in NAPI via igc_ptp_rx_hwtstamp() instead of storing the raw
> ctx->rx_ts pointer in skb_hwtstamps(skb)->netdev_data, and removes the
> ndo_get_tstamp callback.
>
> > diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/et=
hernet/intel/igc/igc_main.c
> > index a3b153bbb081c..beed42ee0bd5b 100644
> > --- a/drivers/net/ethernet/intel/igc/igc_main.c
> > +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> > @@ -1962,6 +1962,19 @@ static void igc_add_rx_frag(struct igc_ring *rx_=
ring,
> >       igc_rx_buffer_flip(rx_buffer, truesize);
> >  }
> >
> > +static void igc_ptp_rx_hwtstamp(struct igc_adapter *adapter,
> > +                             struct igc_inline_rx_tstamps *rx_ts,
> > +                             struct sk_buff *skb)
> > +{
> > +     if (!rx_ts)
> > +             return;
> > +
> > +     skb_hwtstamps(skb)->hwtstamp =3D
> > +             igc_ptp_rx_pktstamp(adapter, rx_ts->timer0);
> > +     skb_hwtstamp_cycles_set(skb,
> > +                             igc_ptp_rx_pktstamp(adapter, rx_ts->timer=
1));
> > +}
>
> [Severity: Low]
> Can these two igc_ptp_rx_pktstamp() calls race with igc_watchdog_task() o=
n
> adapter->link_speed?
>
> igc_ptp_rx_pktstamp() performs a plain unlocked read of adapter->link_spe=
ed
> to pick the RX latency adjustment.  Concurrently, igc_watchdog_task() upd=
ates
> adapter->link_speed without locks (via hw->mac.ops.get_speed_and_duplex()=
 on
> link up, or setting it to 0 on link down):
>
> CPU0 (NAPI)                       CPU1 (kworker)
> igc_ptp_rx_hwtstamp()
>   igc_ptp_rx_pktstamp(..., timer0)
>     switch (adapter->link_speed)
>                                   igc_watchdog_task()
>                                     adapter->link_speed =3D 0;  <-- data =
race
>   igc_ptp_rx_pktstamp(..., timer1)
>     switch (adapter->link_speed)  <-- different latency adjustment
>
> Besides triggering KCSAN, a link-state transition between the two calls c=
an
> apply different RX latency offsets to hwtstamp and hwcycles for the same
> packet (diverging by up to 6450 ns).
>
> Snapshotting adapter->link_speed once with READ_ONCE() before converting
> timer0 and timer1 (paired with WRITE_ONCE() on the writer side) would kee=
p
> both timestamps consistent.

It's the pre-existing 'data-race issue'. The entire structure should
be protected by WRITE/READ_ONCE pair, which I don't intend to
implement at the current stage because honestly I don't see the real
use/value of this. Unless someone objects (please feel free to do so),
I would cook a series of patch to add that pair for the net-next
branch.

Thanks,
Jason

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.31=
469-1-kerneljasonxing@gmail.com?part=3D3
